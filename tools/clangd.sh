#!/bin/bash

file=".clangd"

if [ -f "$file" ]; then
    rm $file
fi
touch $file
echo "CompileFlags:"                                            >> $file
echo "  Add:"                                                   >> $file
echo "    - -I$(readlink -f kernel/src)"                     >> $file
echo "    - -I$(readlink -f kernel/src/klibc)"               >> $file
