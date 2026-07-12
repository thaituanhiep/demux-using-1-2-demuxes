<!---

This file is used to generate your project datasheet. Please fill in the information below and delete any unused
sections.

You can also include images in this folder and reference them in the markdown. Each image must be less than
512 kb in size, and the combined size of all images must be less than 1 MB.
-->

## How it works

This project implements a 1-to-8 demultiplexer by cascading only 1-to-2 demultiplexer cells.

The hierarchy has 3 levels:
- Level 1: 1 cell splits `din` into 2 branches.
- Level 2: 2 cells split the 2 branches into 4 branches.
- Level 3: 4 cells split the 4 branches into 8 outputs.

Total cells used: 7 instances of `demux_1to2`.

Input mapping:
- `ui_in[0]` = `din`
- `ui_in[3:1]` = select bits `sel[2:0]`

Output mapping:
- `uo_out[7:0]` = demux outputs `y[7:0]`

## How to test

Run RTL simulation with cocotb:

```sh
cd test
make -B
```

The test verifies:
- `din = 0`: all outputs are `0`
- `din = 1`: exactly one output is `1`, selected by `sel[2:0]`

## External hardware

No external hardware is required.
