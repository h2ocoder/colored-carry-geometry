// Single-threaded decode. Read one head at a time, storing only attention scores.
#include <algorithm>
#include <cmath>
#include <cstdint>
#if defined(__AVX512F__) && defined(__AVX512BW__)
#include <immintrin.h>
#endif

inline int index6(const uint8_t *code, int pair) {
    const uint8_t *p = code+(pair/4)*3;
    int word = p[0] | (p[1]<<8) | (p[2]<<16);
    return (word >> (6*(pair%4))) & 63;
}

template<int Bits, bool Value>
inline float visit(const float* q, float* out, float weight, int d,
                   const _Float16* raw, const uint8_t* code, const float* book) {
    float dot = 0;
    int i = 0;
#if defined(__AVX512F__) && defined(__AVX512BW__)
    auto acc = _mm512_setzero_ps();
    for (; i+16<=d; i+=16) {
        __m512 x;
        if constexpr (Bits) {
            // One index selects two contiguous floats. Gather eight pairs.
            __m256i idx;
            if constexpr (Bits==3) {
                const uint8_t *p = code+i*3/8;
                int lo = p[0] | (p[1]<<8) | (p[2]<<16);
                int hi = p[3] | (p[4]<<8) | (p[5]<<16);
                auto words = _mm256_setr_epi32(lo,lo,lo,lo,hi,hi,hi,hi);
                auto shifts = _mm256_setr_epi32(0,6,12,18,0,6,12,18);
                idx = _mm256_and_si256(_mm256_srlv_epi32(words,shifts),_mm256_set1_epi32(63));
            } else {
                idx = _mm256_cvtepu8_epi32(_mm_loadl_epi64((const __m128i*)(code+i/2)));
            }
            x = _mm512_castsi512_ps(_mm512_i32gather_epi64(idx,book,8));
        } else {
            x = _mm512_cvtph_ps(_mm256_loadu_si256((const __m256i*)(raw+i)));
        }
        if constexpr (Value)
            _mm512_storeu_ps(out+i,_mm512_fmadd_ps(x,_mm512_set1_ps(weight),_mm512_loadu_ps(out+i)));
        else
            acc = _mm512_fmadd_ps(x,_mm512_loadu_ps(q+i),acc);
    }
    if constexpr (!Value) dot = _mm512_reduce_add_ps(acc);
#endif
    for (;i<d;i++) {
        float x;
        if constexpr (Bits) {
            int idx=Bits==3 ? index6(code,i/2) : code[i/2];
            x=book[2*idx+(i&1)];
        } else x=float(raw[i]);
        if constexpr (Value) out[i] += weight*x;
        else dot += x*q[i];
    }
    return dot;
}

extern "C" void attention(int bits, int hot, int cold, int hot_cap, int cold_cap, int h, int nq, int d,
                          const float* q, const _Float16* raw, const uint8_t* codes,
                          const _Float16* scales, const float* book, float* out, float* scores) {
    const float factor = 1.f/std::sqrt(float(d));
    for(int j=0;j<nq;j++,q+=d,out+=d) {
        const int head = j/(nq/h);
        std::fill(out,out+d,0.f);
        for(int t=0;t<hot;t++)
            scores[t]=visit<0,false>(q,out,0,d,raw+(size_t(head)*hot_cap+t)*d,nullptr,book)*factor;
        for(int t=0;t<cold;t++) {
            size_t k=size_t(head)*cold_cap+t;
            auto ptr=codes+k*(d*bits/8);
            float dot=bits==3 ? visit<3,false>(q,out,0,d,nullptr,ptr,book)
                               : visit<4,false>(q,out,0,d,nullptr,ptr,book);
            scores[hot+t]=dot*float(scales[k])*factor;
        }
        float mx=*std::max_element(scores,scores+hot+cold), sum=0;
        for(int t=0;t<hot+cold;t++) {
            scores[t]=std::exp(scores[t]-mx);
            sum+=scores[t];
        }
        for(int t=0;t<hot;t++)
            visit<0,true>(q,out,scores[t],d,raw+(size_t(h+head)*hot_cap+t)*d,nullptr,book);
        for(int t=0;t<cold;t++) {
            size_t k=size_t(h+head)*cold_cap+t;
            auto ptr=codes+k*(d*bits/8);
            float w=scores[hot+t]*float(scales[k]);
            if(bits==3) visit<3,true>(q,out,w,d,nullptr,ptr,book);
            else visit<4,true>(q,out,w,d,nullptr,ptr,book);
        }
        for(int i=0;i<d;i++) out[i]/=sum;
    }
}

// Exact nearest-site search. The closest site's distance at the cell center
// is at most min_dist + 2 * cell_radius for any winner inside that cell.
namespace {
constexpr int side = 80;
constexpr int width = 16;
constexpr double step = 0.125;
inline double distance2(double x,double y,const float *book,int i) {
    double a=x-book[2*i], b=y-book[2*i+1];
    return a*a+b*b;
}
}

extern "C" void build_grid(int sites,const float *book, uint8_t *grid) {
    for (int j=0;j<side;j++) for(int i=0;i<side;i++,grid+=width) {
        double x=(i+.5-side/2)*step,y=(j+.5-side/2)*step;
        double dist[256];
        for(int k=0;k<sites;k++) dist[k]=distance2(x,y,book,k);
        double bound=std::sqrt(*std::min_element(dist,dist+sites))+step*std::sqrt(2.)+1e-8;
        int count=0;
        for(int k=0;k<sites;k++) if(dist[k]<=bound*bound) {
            if(++count==width) break;
            grid[count]=k;
        }
        grid[0]=count==width ? 0 : count;
    }
}

extern "C" void nearest(size_t n,int sites,const float *xy,const float *book,
                        const uint8_t *grid,uint8_t *codes) {
    for(size_t t=0;t<n;t++,xy+=2) {
        double x=xy[0],y=xy[1];
        int count=0;
        const uint8_t *cell=nullptr;
        if(std::abs(x)<5 && std::abs(y)<5) {
            int i=int(x/step+side/2),j=int(y/step+side/2);
            cell=grid+(j*side+i)*width;
            count=cell[0];
        }
        int best=0;
        double minval=INFINITY;
        for(int k=0;k<(count ? count : sites);k++) {
            int idx=count ? cell[1+k] : k;
            double val=distance2(x,y,book,idx);
            if(val<minval) {best=idx;minval=val;}
        }
        codes[t]=best;
    }
}
