#!/bin/sh

file=$1
name=$(basename "$file" .cpp)
build_dir=".build-cpp"

# ensure folders are in place
[ -d "$build_dir/precompiled" ] || mkdir -p "$build_dir/precompiled"

# ensure there are precompiled header files
precompiled="$build_dir/precompiled/precompiled.h"

if [ ! -f "$precompiled" ] || [ ! -f "$precompiled.gch" ]; then
    echo "#include <bits/stdc++.h>" > "$precompiled"
    g++-15 -x c++-header "$precompiled" -o "$precompiled.gch"
fi

build_args=(
    "-fdiagnostics-color=always"
    "-g"
    "-include"
    "$precompiled"
)


g++-15 "${build_args[@]}" "$file" -o "./$build_dir/$name"

echo "Finished building $name.cpp"
