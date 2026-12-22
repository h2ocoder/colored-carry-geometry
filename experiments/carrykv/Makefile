CXXFLAGS ?= -std=c++17 -O3 -march=native -fPIC
kernel.so: kernel.cpp
	$(CXX) $(CXXFLAGS) -shared $< -o $@

test: kernel.so
	OPENBLAS_NUM_THREADS=1 python -m unittest -v
