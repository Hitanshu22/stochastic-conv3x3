#!/usr/bin/env bash
# Run the self-checking testbench with Icarus Verilog (not tested in the original flow, which used Vivado xsim).
set -e
cd "$(dirname "$0")/.."
mkdir -p sim/out
iverilog -g2012 -o sim/out/tb.vvp rtl/*.v tb/TB_elements.v
vvp sim/out/tb.vvp
