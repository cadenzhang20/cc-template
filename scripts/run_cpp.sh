#!/bin/sh

file=$1
name=$(basename "$file" .cpp)
build_dir=.build-cpp

mkdir -p "$build_dir"


g++-15 -include "./$build_dir/precompiled/precompiled.h" "$file" -o "./$build_dir/$name" \
    && "./$build_dir/$name" < input.txt
    # optional cleanup below
    # ; rm -f "./$build_dir/$name"