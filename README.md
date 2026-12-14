# Stochastic 3x3 Convolution (Bipolar Stochastic Computing, Verilog)

A Verilog implementation of a 3x3 element-wise convolution using **bipolar stochastic computing**.
Each 8-bit operand is converted to a probability, turned into a 256-bit stochastic stream by an LFSR-based
stochastic number generator (SNG), multiplied with a single **XNOR** gate per bit, and the nine product streams
are accumulated into a signed 16-bit result.

## Architecture

```
 a rows (3x24b) ─┐                                  ┌─ sng_unit x9 ─┐
 b rows (3x24b) ─┴─ matrix_input ─ signed_to_bipolar_prob x18 ─ sng_array_18 ─┤ XNOR products (256b x9)
                                                                    └─ stochastic_product_regs_9 ─ stochastic_sum_9_bipolar ─ conv_out[15:0]
```

| Module | Role |
|---|---|
| `lfsr8` | 8-bit LFSR pseudo-random source (parameterised seed) |
| `matrix_input` | Registers the 3x3 image window (`a`) and 3x3 kernel (`b`) from 24-bit rows (three 8-bit elements each) |
| `signed_to_bipolar_prob` | Maps a signed value to an 8-bit bipolar probability (`IS_KERNEL` selects kernel/image mapping) |
| `sng_unit` / `sng_array_18` | Stochastic number generators (one per operand, 18 total) |
| `stochastic_product_regs_9` | Bipolar multiplication (XNOR) and capture of 9 x 256-bit product streams |
| `stochastic_sum_9_bipolar` | Sums the nine bipolar streams into a signed 16-bit result |
| `matrix_stochastic_top` | Top level: `product_enable` starts product generation, `add_enable` starts accumulation |

Kernel values supported: -2, -1, 0, +1, +2 (8-bit two's complement). Stream length: 256 (`STREAM_LEN`).

## Repository layout

```
rtl/        Synthesisable Verilog sources
tb/         Testbench (TB_elements.v)
sim/        Simulation helper script
docs/       RTL architecture and timing waveform PDFs; test screenshots in docs/images/
reports/    Vivado post-implementation utilization report
```

## Simulation

The testbench `tb/TB_elements.v` (top: `TB_elements`) is self-checking and runs 5 directed test cases.
For example, image `10..90` with kernel `[-1 -1 -1; 0 0 0; +1 +1 +1]` has expected convolution **180**.

- **Vivado:** add `rtl/*.v` as design sources and `tb/TB_elements.v` as a simulation source, set `TB_elements` as top.
- **Icarus Verilog:** `./sim/run_iverilog.sh` (untested helper).

Recorded result: 5/5 tests passed (see `docs/images/Summary_test_case.png`, `Test_case1..5.png`).
A 32x32 image run (Sobel Gx, 30x30 = 900 windows) also passed 900/900 (`docs/images/Image_matrix_output.png`,
`32x32_input.png`, `32x32_output.png`).

## Implementation results

Vivado 2025.2, `xc7a100tcsg324-1` (Artix-7), routed design: **1142 Slice LUTs (1.80%)**, **2663 registers (2.10%)**,
0 DSPs, 0 BRAM. Full report: `reports/lut_report_impl.rpt`.

## Documents

- `docs/RTL_architecture.pdf` - RTL schematic
- `docs/Timing_Waveform.pdf` - simulation timing waveform
