# AXI Protocol Slave Verification (UVM)

A comprehensive Universal Verification Methodology (UVM) testbench developed in SystemVerilog to verify an **AXI Slave Memory Controller**. The environment verifies all 5 independent AXI channels across multiple transfer sizes, burst types, wrapping boundary calculations, and error-handling conditions.

---

## 🚀 Project Highlights

* **100% Functional & Code Coverage** achieved across all valid address spaces, transfer sizes, strobe assertions, and burst modes.
* **34/34 Directed & Constrained-Random Test Cases Passed** with zero protocol violations or data mismatches.
* **Self-Checking Scoreboard** with dynamic memory model, write strobe masking, and automated pass/fail report generation.

🔗 **Live Simulation:** [EDA Playground - AXI Slave Verification](https://www.edaplayground.com/x/QcdY)

---

## 🏗️ Architecture & Features

* **Channels Verified:**
  * Write Address Channel (`AW`)
  * Write Data Channel (`W`) with Strobe (`WSTRB`) handling
  * Write Response Channel (`B`)
  * Read Address Channel (`AR`)
  * Read Data Channel (`R`)
* **Burst Types Supported:**
  * `FIXED` (0b00): Repetitive access to identical target address.
  * `INCR` (0b01): Continuous linear burst across memory boundaries.
  * `WRAP` (0b10): Wrapping burst calculations on aligned 2-byte, 4-byte, 8-byte, 16-byte, 32-byte, and 64-byte boundaries.
* **Response Generation:**
  * `OKAY` (2'b00): Valid in-bound accesses.
  * `SLVERR` (2'b11): Out-of-bounds addresses ($\ge 128$) or unsupported burst configurations.

---

## 📋 Test Suite Breakdown

| # | Test Name | Burst Type | Beats (Length) | Transfer Size | Status |
|---|---|---|---|---|---|
| 1 | `test_fixed1_1byte` | FIXED | 1 Beat | 1 Byte | **PASSED** |
| 2 | `test_fixed4_1byte` | FIXED | 4 Beats | 1 Byte | **PASSED** |
| 3 | `test_fixed8_1byte` | FIXED | 8 Beats | 1 Byte | **PASSED** |
| 4 | `test_fixed16_1byte` | FIXED | 16 Beats | 1 Byte | **PASSED** |
| 5 | `test_fixed1_2bytes` | FIXED | 1 Beat | 2 Bytes | **PASSED** |
| 6 | `test_fixed4_2bytes` | FIXED | 4 Beats | 2 Bytes | **PASSED** |
| 7 | `test_fixed8_2bytes` | FIXED | 8 Beats | 2 Bytes | **PASSED** |
| 8 | `test_fixed16_2bytes` | FIXED | 16 Beats | 2 Bytes | **PASSED** |
| 9 | `test_fixed1_4bytes` | FIXED | 1 Beat | 4 Bytes | **PASSED** |
| 10 | `test_fixed4_4bytes` | FIXED | 4 Beats | 4 Bytes | **PASSED** |
| 11 | `test_fixed8_4bytes` | FIXED | 8 Beats | 4 Bytes | **PASSED** |
| 12 | `test_fixed16_4bytes` | FIXED | 16 Beats | 4 Bytes | **PASSED** |
| 13 | `test_incr1_1byte` | INCR | 1 Beat | 1 Byte | **PASSED** |
| 14 | `test_incr4_1byte` | INCR | 4 Beats | 1 Byte | **PASSED** |
| 15 | `test_incr8_1byte` | INCR | 8 Beats | 1 Byte | **PASSED** |
| 16 | `test_incr16_1byte` | INCR | 16 Beats | 1 Byte | **PASSED** |
| 17 | `test_incr1_2bytes` | INCR | 1 Beat | 2 Bytes | **PASSED** |
| 18 | `test_incr4_2bytes` | INCR | 4 Beats | 2 Bytes | **PASSED** |
| 19 | `test_incr8_2bytes` | INCR | 8 Beats | 2 Bytes | **PASSED** |
| 20 | `test_incr16_2bytes` | INCR | 16 Beats | 2 Bytes | **PASSED** |
| 21 | `test_incr1_4bytes` | INCR | 1 Beat | 4 Bytes | **PASSED** |
| 22 | `test_incr4_4bytes` | INCR | 4 Beats | 4 Bytes | **PASSED** |
| 23 | `test_incr8_4bytes` | INCR | 8 Beats | 4 Bytes | **PASSED** |
| 24 | `test_incr16_4bytes` | INCR | 16 Beats | 4 Bytes | **PASSED** |
| 25 | `test_wrap4_1byte` | WRAP | 4 Beats | 1 Byte | **PASSED** |
| 26 | `test_wrap8_1byte` | WRAP | 8 Beats | 1 Byte | **PASSED** |
| 27 | `test_wrap16_1byte` | WRAP | 16 Beats | 1 Byte | **PASSED** |
| 28 | `test_wrap4_2bytes` | WRAP | 4 Beats | 2 Bytes | **PASSED** |
| 29 | `test_wrap8_2bytes` | WRAP | 8 Beats | 2 Bytes | **PASSED** |
| 30 | `test_wrap16_2bytes` | WRAP | 16 Beats | 2 Bytes | **PASSED** |
| 31 | `test_wrap4_4bytes` | WRAP | 4 Beats | 4 Bytes | **PASSED** |
| 32 | `test_wrap8_4bytes` | WRAP | 8 Beats | 4 Bytes | **PASSED** |
| 33 | `test_wrap16_4bytes` | WRAP | 16 Beats | 4 Bytes | **PASSED** |
| 34 | `test_slverr` | ALL | Variable | Out-of-Bound ($\ge 128$) | **PASSED** |

---

## 🛠️ Verification Environment Structure

```text
├── top_file.sv                # Top testbench module & DUT instantiation
├── axi_interface.sv           # SystemVerilog Interface with signal bundles
├── axi_slave.sv               # Synthesizable AXI Slave DUT
└── tb_classes/
    ├── axi_trans.sv           # Sequence item defining AXI transaction attributes
    ├── axi_driver.sv          # Active driver driving AW/W/B/AR/R handshakes
    ├── axi_monitor.sv         # Passive monitor sampling bus transactions
    ├── axi_sequencer.sv       # UVM Sequencer
    ├── axi_scoreboard.sv      # Reference memory model & check mechanisms
    ├── axi_coverage.sv        # Functional covergroup collector
    ├── axi_agent.sv           # UVM Agent encapsulating Driver, Sqr, Mon
    ├── axi_env.sv             # UVM Environment integrating Agent & Scoreboard
    └── axi_test_collection.sv        # Test definitions (Tests 1 - 34)
