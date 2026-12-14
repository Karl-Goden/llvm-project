SUDA_ROOT ?= $(HOME)/suda_root

.PHONY: build clean install

build:
	cmake -B build -G Ninja ./llvm \
          -DCMAKE_BUILD_TYPE=Release \
          -DCMAKE_C_COMPILER=clang \
          -DCMAKE_CXX_COMPILER=clang++ \
          -DCMAKE_INSTALL_PREFIX=${SUDA_ROOT} \
          -DLLVM_BUILD_LLVM_DYLIB=ON \
          -DLLVM_CCACHE_BUILD=ON \
          -DLLVM_ENABLE_ASSERTIONS=ON \
          -DLLVM_ENABLE_LLD=ON \
          -DLLVM_ENABLE_PROJECTS="clang;lld" \
          -DLLVM_INSTALL_TOOLCHAIN_ONLY=ON \
          -DLLVM_INSTALL_UTILS=ON \
          -DLLVM_TARGETS_TO_BUILD="X86;RISCV"
	cmake --build build

install: build
	cmake --install build

clean:
	rm -fr build
