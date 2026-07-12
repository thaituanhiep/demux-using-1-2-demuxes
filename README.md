# DEMUX 1-to-8 Using 1-to-2 DEMUXes

This project implements a hierarchical 1-to-8 DEMUX built only from 1-to-2 DEMUX blocks.

## Design summary

- Top module: tt_um_demux_1to8_1to2
- Building block: demux_1to2
- Structure: 3 levels, 7 instances of demux_1to2

## Pin mapping

- Inputs:
  - ui_in[0] = din
  - ui_in[3:1] = sel[2:0]
- Outputs:
  - uo_out[7:0] = y[7:0]
- Unused:
  - ui_in[7:4], all uio pins

## Expected behavior

- If din = 0, then uo_out = 8'b00000000.
- If din = 1, exactly one output bit is high:
  - sel = 0 -> uo_out = 8'b00000001
  - sel = 1 -> uo_out = 8'b00000010
  - ...
  - sel = 7 -> uo_out = 8'b10000000

## Run simulation

From the test folder:

```sh
make -B
```

If your environment does not have make on Windows, run the simulation inside WSL or MSYS2, or install a make package and Icarus Verilog.

Windows-friendly alternative (no make required):

```sh
cd test
python run.py
```
