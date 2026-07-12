/*
 * Copyright (c) 2024 Your Name
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module demux_1to2 (
  input  wire din,
  input  wire sel,
  output wire y0,
  output wire y1
);
  assign y0 = din & ~sel;
  assign y1 = din & sel;
endmodule

module demux_1to8_using_1to2 (
  input  wire       din,
  input  wire [2:0] sel,
  output wire [7:0] y
);
  wire l1_0;
  wire l1_1;
  wire l2_0;
  wire l2_1;
  wire l2_2;
  wire l2_3;

  // Level 1
  demux_1to2 d0 (
    .din(din),
    .sel(sel[2]),
    .y0 (l1_0),
    .y1 (l1_1)
  );

  // Level 2
  demux_1to2 d1 (
    .din(l1_0),
    .sel(sel[1]),
    .y0 (l2_0),
    .y1 (l2_1)
  );
  demux_1to2 d2 (
    .din(l1_1),
    .sel(sel[1]),
    .y0 (l2_2),
    .y1 (l2_3)
  );

  // Level 3
  demux_1to2 d3 (
    .din(l2_0),
    .sel(sel[0]),
    .y0 (y[0]),
    .y1 (y[1])
  );
  demux_1to2 d4 (
    .din(l2_1),
    .sel(sel[0]),
    .y0 (y[2]),
    .y1 (y[3])
  );
  demux_1to2 d5 (
    .din(l2_2),
    .sel(sel[0]),
    .y0 (y[4]),
    .y1 (y[5])
  );
  demux_1to2 d6 (
    .din(l2_3),
    .sel(sel[0]),
    .y0 (y[6]),
    .y1 (y[7])
  );
endmodule

module tt_um_demux_1to8_1to2 (
    input  wire [7:0] ui_in,    // Dedicated inputs
    output wire [7:0] uo_out,   // Dedicated outputs
    input  wire [7:0] uio_in,   // IOs: Input path
    output wire [7:0] uio_out,  // IOs: Output path
    output wire [7:0] uio_oe,   // IOs: Enable path (active high: 0=input, 1=output)
    input  wire       ena,      // always 1 when the design is powered, so you can ignore it
    input  wire       clk,      // clock
    input  wire       rst_n     // reset_n - low to reset
);

  wire [7:0] y;

  // Mapping:
  // ui_in[0]   = din
  // ui_in[3:1] = sel[2:0]
  // uo_out[7:0] = demux outputs
  demux_1to8_using_1to2 u_demux (
      .din(ui_in[0]),
      .sel(ui_in[3:1]),
      .y  (y)
  );

  assign uo_out  = y;
  assign uio_out = 0;
  assign uio_oe  = 0;

  // List all unused inputs to prevent warnings
  wire _unused = &{ena, clk, rst_n, ui_in[7:4], uio_in, 1'b0};

endmodule
