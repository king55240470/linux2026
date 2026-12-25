#!/bin/bash
# Experiment 2: count executable regular files in the current directory.
# Directories are executable too, so exclude them with [ -f ].

count=0
for item in *; do
    [ -f "./$item" ] || continue
    if [ -x "./$item" ]; then
        count=$((count + 1))
    fi
done

echo "Total of $count files executable"
