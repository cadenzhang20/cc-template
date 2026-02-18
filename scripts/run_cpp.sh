#!/bin/sh

file=$1
name=$(basename "$file" .cpp)
build_dir=.build-cpp
scripts_dir="./scripts"

mkdir -p "$build_dir"


/bin/sh "$scripts_dir/build_cpp.sh" "$file" \
    && "./$build_dir/$name" < input.txt
    # optional cleanup below
    # ; rm -f "./$build_dir/$name"