#!/bin/bash
    
export PATH="/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin" # linux, double confirmed

export VERILATOR_ROOT="/opt/verilator/share/verilator"
export PATH="$PATH:$VERILATOR_ROOT/bin"


# --binary will generate the driver code (eg. sim_main.cpp) automatically in cpp
# but i keep the sim_main.cpp for emscripten-porting
rm -rf ./obj_dir/ && \
verilator -Wall --no-timing --cc --top-module top adder.v top.v

# source /opt/emsdk/emsdk_env.sh
source /home/runner/work/_temp/1ce910aa-2fad-42c6-b674-1558805845fd/emsdk-main/emsdk_env.sh
# emcc -O3 -std=c++14 \
#     -lembind \
#     -I$VERILATOR_ROOT/include \
#     -I./obj_dir \
#     sim_main.cpp --no-entry -sERROR_ON_UNDEFINED_SYMBOLS=0 -sINITIAL_MEMORY=128kb -sALLOW_MEMORY_GROWTH -sTOTAL_STACK=64kb -o sim_main.js



# em++ -O3 -std=c++14 \
#   -I$VERILATOR_ROOT/include \
#   -I./obj_dir \
#   sim_main.cpp \
#   $VERILATOR_ROOT/include/verilated.cpp \
#   -lembind \
#   --no-entry \
#   -sINITIAL_MEMORY=16MB \
#   -sSTACK_SIZE=1MB \
#   -sALLOW_MEMORY_GROWTH=1 \
#   -o sim_main.js

em++ -O3 -std=c++17 \
  -I$VERILATOR_ROOT/include \
  -I$VERILATOR_ROOT/include/vltstd \
  -I./obj_dir \
  sim_main.cpp \
  $VERILATOR_ROOT/include/verilated.cpp \
  ./obj_dir/Vtop*.cpp \
  -lembind \
  --no-entry \
  -sMODULARIZE=1 \
  -sEXPORT_NAME="createSimModule" \
  -sINITIAL_MEMORY=16MB \
  -sSTACK_SIZE=1MB \
  -sALLOW_MEMORY_GROWTH=1 \
  -o sim_main.js