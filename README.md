# UVM Verification IP & Testbenches

[![svlang-lint](https://github.com/milankubavat/UVM/actions/workflows/svlang-lint.yml/badge.svg)](https://github.com/milankubavat/UVM/actions/workflows/svlang-lint.yml)
![SystemVerilog](https://img.shields.io/badge/SystemVerilog-IEEE_1800--2023-blue)
![UVM](https://img.shields.io/badge/UVM-1.2-2ea44f)
![SV++](https://img.shields.io/badge/Simulator-SV++-6f42c1)
![svlang](https://img.shields.io/badge/Linter-svlang_0_errors-brightgreen)

SystemVerilog / UVM 1.2 Verification IP and block-level testbenches integrated with **[SV++](https://github.com/mayurkubavat/svpp)** (with QuestaSim fallback) and **[svlang](https://github.com/mayurkubavat/svlang)** static analysis.

## Projects

| Project | Description | Default Test | Status |
| :--- | :--- | :--- | :--- |
| `ClockResetVIP` | Configurable Clock & Reset UVM VIP (active/passive agents) | `ClockResetBaseTest` | SV++ PASS · svlang 0/0/0 |
| `ahb_lite_tesetbench` | AMBA 3 AHB-Lite UVM master/slave testbench skeleton | `ahb_base_test` | SV++ PASS · svlang 0/0/0 |
| `spi_testbench` | SPI UVM master + reactive slave testbench (`write`, `write_read`) | `spi_write_read_test` | SV++ PASS · svlang 0/0/0 |
| `register_layer` | UVM RAL frontdoor register write/readback testbench + DUT | `test` | SV++ PASS · svlang 0/0/0 |
| `uart_testbench` | Wishbone UART 16550 UVM testbench (bring your own `uart_rtl/`) | `uart_test_txrx` | RTL gitignored |

## Quick Start (SV++ & svlang)

```sh
# Run SPI write+read test on SV++ (writes spi_write_read_test.vcd)
cd spi_testbench/sim
python3 run.py -t spi_write_read_test

# Run and open waveforms in SV++ workbench GUI
python3 run.py -t spi_write_read_test --gui

# Run svlang static lint + UVM Methodology Guide conformance
python3 run.py --lint

# Run UVM RAL register testbench
cd ../../register_layer
python3 run.py -t test
python3 run.py --lint
```

> Use `--sim questa` with `run.py` if you want to invoke Mentor/Siemens QuestaSim instead of SV++.
