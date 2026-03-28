#!/bin/bash

set -e

CC=g++

if [[ ! -d build ]]; then
    mkdir build
else
    rm -r build
    mkdir build
fi

echo "Building the shared library" 
${CC} -shared -fPIC shared_library.cpp -o build/libshared_library.so

echo "Buidling the executable"
${CC} main.cpp -Lbuild -lshared_library -Wl,-rpath=./build -o build/main

echo "Running the exectuable"
echo -e "\nOUTPUT:"
# the below line is required if we didn't pass the 
# -rpath= flag to the linker above.

# LD_LIBRARY_PATH=$(pwd):${LD_LIBRARY_PATH}
./build/main
