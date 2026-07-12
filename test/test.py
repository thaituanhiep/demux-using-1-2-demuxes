# SPDX-FileCopyrightText: © 2024 Tiny Tapeout
# SPDX-License-Identifier: Apache-2.0

import cocotb
from cocotb.clock import Clock
from cocotb.triggers import ClockCycles


@cocotb.test()
async def test_demux_1to8_using_1to2(dut):
    dut._log.info("Start demux verification")

    clock = Clock(dut.clk, 10, unit="us")
    cocotb.start_soon(clock.start())

    dut.ena.value = 1
    dut.ui_in.value = 0
    dut.uio_in.value = 0
    dut.rst_n.value = 0
    await ClockCycles(dut.clk, 2)
    dut.rst_n.value = 1

    # Check all select lines with din = 0 -> all outputs must be 0
    for sel in range(8):
        dut.ui_in.value = (sel << 1) | 0
        await ClockCycles(dut.clk, 1)
        got = int(dut.uo_out.value)
        assert got == 0, f"din=0 sel={sel}: expected 0x00, got 0x{got:02x}"

    # Check all select lines with din = 1 -> exactly one output must be high
    for sel in range(8):
        dut.ui_in.value = (sel << 1) | 1
        await ClockCycles(dut.clk, 1)
        got = int(dut.uo_out.value)
        exp = 1 << sel
        assert got == exp, f"din=1 sel={sel}: expected 0x{exp:02x}, got 0x{got:02x}"
