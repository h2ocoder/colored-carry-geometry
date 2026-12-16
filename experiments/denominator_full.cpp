// Optional full gcd check. See Denominator-switch.md for commands.
#include <gmpxx.h>
#include <array>
#include <iostream>
#include <stdexcept>
#include <string>
#include <utility>
using namespace std;

struct Word {
    unsigned long bits;
    mpz_class slope, offset;
};

Word join(const Word& x,const Word& y) {
    return {x.bits+y.bits, x.slope*y.slope,
            x.offset*y.slope+(y.offset<<x.bits)};
}

Word cycle(unsigned i,unsigned j,const array<Word,8>& blocks) {
    if (j-i==1)
        return blocks[(i%23==0)+2*(i%83==0)];
    auto mid=(i+j)/2;
    return join(cycle(i,mid,blocks),cycle(mid,j,blocks));
}

void require(bool good) {
    if (!good) throw runtime_error("certificate mismatch");
}

unsigned long width(const mpz_class& x) {
    return mpz_sizeinbase(x.get_mpz_t(),2);
}

mpz_class power(const mpz_class& v,unsigned n) {
    mpz_class z;
    mpz_pow_ui(z.get_mpz_t(),v.get_mpz_t(),n);
    return z;
}

mpz_class exact_gcd(const mpz_class& x,const mpz_class& y) {
    mpz_class z;
    mpz_gcd(z.get_mpz_t(),x.get_mpz_t(),y.get_mpz_t());
    return z;
}

int main() {
    string w;
    array<unsigned,3> slots;
    cin>>w>>slots[0]>>slots[1]>>slots[2];
    require(cin.good() && w.size()==15601 && slots==array<unsigned,3>{5148,5150,5152});
    array<Word,8> blocks;
    for (unsigned mask=0;mask<8;++mask) {
        string t=w;
        for (int j=0;j<3;++j) {
            auto i=slots[j];
            require(t.substr(i,2)=="12");
            if (mask>>j&1) swap(t[i],t[i+1]);
        }
        Word z{0,1,0};
        for (char ch:t) {
            require(ch=='1' || ch=='2');
            z.offset=z.offset*3+(mpz_class(1)<<z.bits);
            z.slope*=3;
            z.bits+=ch-'0';
            require(z.bits==24727 || (mpz_class(1)<<z.bits)<z.slope);
        }
        require(z.bits==24727);
        blocks[mask]=z;
    }
    Word rest=cycle(1,23*83,blocks);
    Word first=join(blocks[3],rest), flipped=join(blocks[7],rest);
    require(first.bits==47203843 && flipped.slope==first.slope);
    mpz_class D=(mpz_class(1)<<first.bits)-first.slope;
    mpz_class X=mpz_class(1)<<24727, Y=blocks[0].slope;
    mpz_class T=X-Y, hp=(power(X,23)-power(Y,23))/T, hr=(power(X,83)-power(Y,83))/T;
    mpz_class M=T*hp*hr, phi=D/M;
    require(M*phi==D && D>0);
    for(const auto& z:blocks) {
        mpz_class err=abs(z.offset-47754235*T);
        require((err<<116)<T);
    }
    cout<<"raw "<<width(D)<<" top cyclotomic "<<width(phi)<<endl;
    // The entire mixed factor divides the first offset. Remove it exactly,
    // then compute both gcds on the remaining modulus using Euclid.
    mpz_class B=first.offset/phi;
    require(B*phi==first.offset);
    require(flipped.offset-first.offset==(blocks[7].offset-blocks[3].offset)*rest.slope);
    require(exact_gcd(blocks[7].offset-blocks[3].offset,T)==1);
    mpz_class delta=blocks[7].offset-blocks[3].offset;
    require(delta>0);
    while (mpz_even_p(delta.get_mpz_t())) delta>>=1;
    while (delta%3==0) delta/=3;
    require(delta==1);
    // Thus the new offset is a unit modulo phi, including shared primes.
    mpz_class g=exact_gcd(B,M), gp=exact_gcd(flipped.offset,M);
    require(exact_gcd(g,hp*hr)==1 && exact_gcd(g,gp)==1);
    require(g==5 && gp==1 && width(D)==47203839 && width(phi)==44607508);
    require(width(phi*g)==44607511 && width(M/g)==2596328);
    cout<<"original gcd bits "<<width(phi*g)<<" residual bits "<<width(M/g)<<endl;
    cout<<"flipped gcd bits "<<width(gp)<<" residual bits "<<width(D/gp)<<endl;
    if (width(g)<100) cout<<"original extra gcd "<<g<<endl;
    if (width(gp)<100) cout<<"flipped gcd "<<gp<<endl;
}
