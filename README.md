# HDLBits in Verilog

[![Verilog RTL](assets/verilog.svg)](rtl/) [![RTL and gate-level regression](https://github.com/CircuitSage25/HDLBits-Verilog-Solutions/actions/workflows/verify.yml/badge.svg?branch=main)](https://github.com/CircuitSage25/HDLBits-Verilog-Solutions/actions/workflows/verify.yml)

Five original solutions cover gates, vectors, arithmetic and clocked logic. Each exercise compiles independently as `top_module`.

[**Verilog RTL**](rtl/) · [SystemVerilog testbench](tb/bench.sv) · [Required](#simulation-results-required) · [Observed](#simulation-results-observed) · [Run logs](results/summary.txt)

## 512 simulated cycles checked

The three-bit adder exposes every carry. Checking only the final sum would miss a fault on the lowest carry output.

## Simulation Results (Required)

The annotated reference below pairs the test requirements with the original simulation output.

The decade counter must wrap after nine. The register must capture the input byte on the rising edge.

![Annotated reference for Five HDLBits exercises](results/simulation.png)

## Simulation Results (Observed)

Native GTKWave 3.3.121 capture from the Icarus Verilog simulation. Marker times are in nanoseconds and bus values are hexadecimal.

**106 ns** · After the 105 ns edge, `decade=0` and `q=0A`. Reversing the bits of `0A` gives `50`.

![GTKWave capture of Five HDLBits exercises](results/gtkwave.png)

<details>
<summary>Reopen this waveform in GTKWave</summary>

After installing the project dependencies and GTKWave, run `make verify` from the repository root. Open the generated trace with the saved signal layout and marker.

```sh
gtkwave -6 -r results/gtkwave.rc build/trace.vcd results/gtkwave.gtkw
```

</details>

## Architecture and operating rules

```mermaid
flowchart LR
  A[Stimulus] --> C[Gates and bit reversal]
  A --> D[Three-bit ripple sum]
  A --> E[Register and decade counter]
  C --> P[Reference checks]
  D --> P
  E --> P
```

The local build defines `LOCAL_TEST` to assign distinct module names. Open a source file to see its standalone interface.

| Problem and source | Implementation |
|---|---|
| [Xnorgate](https://hdlbits.01xz.net/wiki/Xnorgate) · [RTL](rtl/beginner/gates/Xnorgate.v) | Beginner · Compare two bits using XNOR |
| [Vectorr](https://hdlbits.01xz.net/wiki/Vectorr) · [RTL](rtl/beginner/vectors/Vectorr.v) | Beginner · Connect bit i to bit 7−i |
| [Dff8r](https://hdlbits.01xz.net/wiki/Dff8r) · [RTL](rtl/beginner/registers/Dff8r.v) | Beginner · Reset eight D flip-flops synchronously |
| [Adder3](https://hdlbits.01xz.net/wiki/Adder3) · [RTL](rtl/intermediate/arithmetic/Adder3.v) | Intermediate · Export each stage’s carry |
| [Count10](https://hdlbits.01xz.net/wiki/Count10) · [RTL](rtl/intermediate/counters/Count10.v) | Intermediate · Wrap to zero after nine |

Difficulty labels are local to this collection. Vectorr reverses wires without adding logic, so Yosys reports zero cells.

## How the testbench works

The bench sweeps all 256 bytes, four gate pairs and 128 adder inputs. Each carry is checked against overflow of the corresponding masked partial sum. The counter is compared to elapsed clocks modulo ten and the register is checked on both sides of the edge. Each standalone top also passes independent compilation and synthesis.

```text
PASS 512 cycles | 5 exercises | 256 bytes | 128 adder inputs | 5 reset edges
```

| Check | Recorded output |
|---|---|
| RTL simulation | [Icarus 12.0](results/rtl.log) · [Verilator 5.032](results/verilator.log) |
| Generic synthesis | [Yosys 0.52 cell counts](results/synthesis.txt) |
| Netlist simulation | [Icarus replay](results/netlist.log) |

**Fault injection** · The bench detected a counter wrapping at eight, an XOR in place of XNOR and a missing low carry. The [fault log](results/faults.txt) shows the expected failures from these temporary copies. The unmodified design passed all three simulation runs.

## Run the tests

From the repository root on Linux, use `make sim` for an Icarus trace or `make verify` for the full regression, including fault injection. Open `build/trace.vcd` or `build/netlist.vcd` in GTKWave.

<details>
<summary><strong>Install dependencies and reproduce the annotated reference</strong></summary>

Use Python 3.10+, GNU Make, a C++ compiler and Verilator 5 with timing support. On Ubuntu 24.04 or Debian 13, from the repository root, run

```sh
sudo apt-get update
sudo apt-get install -y make g++ python3 iverilog verilator yosys gtkwave
make sim                  # Icarus and VCD
make verify               # both simulators, synthesis, netlist, faults and docs
gtkwave -6 -r results/gtkwave.rc build/trace.vcd results/gtkwave.gtkw
```

For a fresh annotated reference, install Playwright in a Python virtual environment, run `python -m playwright install chromium` and use `make capture`. The script uses system Chromium if available. It leaves the GTKWave capture unchanged.

[RTL](rtl/) contains the hardware. [Testbench](tb/bench.sv) holds the reference checks. [Scripts](scripts/) automate builds, documentation checks and trace rendering. Local outputs including `netlist.vcd` stay under ignored `build/`.

GitHub language statistics cover the Verilog implementation. The SystemVerilog testbench and Python automation are included in the repository and excluded from the language breakdown.

</details>

## Limits and next experiment

Local results only. No HDLBits submission or acceptance is claimed. The input streams cover each exercise individually. The tests use simulation only.

Add priority encoding and an FSM exercise with separate local reference models. Generic cell counts can include scope metadata and do not establish physical area, power or timing.

## RTL and netlist comparison

`make verify` [compares the traces](scripts/compare.py) of all 6 monitored outputs from the first reset edge at 5 ns. It checks settled values and transition times, including X and Z bits, and reports the first difference. See `build/comparison.txt` for the interval checked. This covers the simulated inputs with zero gate delays.

## Interview questions

Why does the bit reversal synthesize to wires? How can you verify each exported carry without copying the adder structure?

## References and license

[Icarus documentation](https://steveicarus.github.io/iverilog/) · [Verilator guide](https://verilator.org/guide/latest/) · [Yosys documentation](https://yosyshq.readthedocs.io/projects/yosys/en/latest/) · [MIT](LICENSE)

[Portfolio](https://github.com/CircuitSage25/ECE-Engineering-Portfolio) · [Digital logic results](https://github.com/CircuitSage25/ECE-Engineering-Portfolio/blob/main/DIGITAL_LOGIC_RESULTS.md) · [Verilog-Digital-Logic-Library](https://github.com/CircuitSage25/Verilog-Digital-Logic-Library)
