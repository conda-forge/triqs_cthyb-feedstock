#!/usr/bin/env bash

mkdir build
cd build

export CXXFLAGS="$CXXFLAGS -D_LIBCPP_DISABLE_AVAILABILITY"

cmake ${CMAKE_ARGS} \
    -DCMAKE_BUILD_TYPE=Release \
    -DBuild_Deps=IfNotFound \
    -DMeasureG2=ON \
    -DNFFT3_ROOT=$PREFIX \
    ..

make -j1 VERBOSE=1

CTEST_OUTPUT_ON_FAILURE=1 ctest

make install
