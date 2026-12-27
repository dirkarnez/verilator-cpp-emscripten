#!/bin/bash
    
export PATH="/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin" # linux, double confirmed

export VERILATOR_ROOT="/opt/verilator/share/verilator"
export PATH="$PATH:$VERILATOR_ROOT/bin"


# --binary will generate the driver code (eg. sim_main.cpp) automatically in cpp
# but i keep the sim_main.cpp for emscripten-porting
rm -rf ./obj_dir/ && \
verilator -Wall --cc --binary --top-module top adder.v top.v

# source /opt/emsdk/emsdk_env.sh
# emcc -O3 -std=c++14 -I/opt/verilator/include -lembind -I./ sim_main.cpp --no-entry -sERROR_ON_UNDEFINED_SYMBOLS=0 -sINITIAL_MEMORY=128kb -sALLOW_MEMORY_GROWTH -sTOTAL_STACK=64kb -o sim_main.js




# ./obj_dir/Vtop