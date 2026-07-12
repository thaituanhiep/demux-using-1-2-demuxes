from pathlib import Path

from cocotb_tools.runner import get_runner


def main() -> None:
    this_dir = Path(__file__).resolve().parent
    src_dir = this_dir.parent / "src"

    verilog_sources = [
        src_dir / "project.v",
        this_dir / "tb.v",
    ]

    runner = get_runner("icarus")
    runner.build(
        sources=verilog_sources,
        hdl_toplevel="tb",
        build_dir=this_dir / "sim_build" / "rtl_runner",
        build_args=[f"-I{src_dir}"],
        always=True,
    )
    runner.test(
        hdl_toplevel="tb",
        test_module="test",
    )


if __name__ == "__main__":
    main()
