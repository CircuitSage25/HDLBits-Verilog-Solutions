# HDLBits · Verilog solutions

**CircuitSage25 · Day 1 · Project 04/50** · [ECE-Engineering-Portfolio](https://github.com/CircuitSage25/ECE-Engineering-Portfolio)

Practice combinational and sequential reasoning through five original implementations. Each source can be compiled alone as `top_module`. The local build defines `LOCAL_TEST` to give each exercise a distinct module name.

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

| Concept | Level | Problem | Source | Design |
|---|---|---|---|---|
| Gates | Beginner | [Xnorgate](https://hdlbits.01xz.net/wiki/Xnorgate) | [RTL](rtl/beginner/gates/Xnorgate.v) | Complement XOR to detect equality |
| Vectors | Beginner | [Vectorr](https://hdlbits.01xz.net/wiki/Vectorr) | [RTL](rtl/beginner/vectors/Vectorr.v) | Wire bit i to bit 7−i |
| Arithmetic | Intermediate | [Adder3](https://hdlbits.01xz.net/wiki/Adder3) | [RTL](rtl/intermediate/arithmetic/Adder3.v) | Propagate each carry to the next stage and export all three |
| Registers | Beginner | [Dff8r](https://hdlbits.01xz.net/wiki/Dff8r) | [RTL](rtl/beginner/registers/Dff8r.v) | Eight rising-edge D flip-flops with synchronous reset |
| Counters | Intermediate | [Count10](https://hdlbits.01xz.net/wiki/Count10) | [RTL](rtl/intermediate/counters/Count10.v) | Return to zero after 9 or a synchronous reset |

Difficulty labels are local to this collection. Reversal is purely wiring, so zero logic cells for Vectorr is expected.

## Verification and measured results

The bench sweeps all 256 bytes, four gate pairs and 128 adder inputs. Each carry is checked against overflow of the corresponding masked partial sum. The counter is compared to elapsed clocks modulo ten and the register is checked on both sides of the edge. Each standalone top also passes independent compilation and synthesis.

```text
PASS 512 cycles | 5 exercises | 256 bytes | 128 adder inputs | 5 reset edges
```

At 15 ns byte 01 is captured and its reversed wire bus is 80 hex. The decade counter returns to zero at 105 ns after ten non-reset edges.

![Simulation waveform and Icarus run log](results/simulation.png)

The screenshot captures a selected interval from the Icarus VCD and the full-run console summary. The horizontal scale is simulation time. Bus values are hexadecimal. X denotes an unknown value before initialization.

| Check | Evidence |
|---|---|
| Icarus Verilog 12.0, self-checking RTL | [Run log](results/rtl.log) |
| Verilator 5.032, lint and independent RTL execution | [Run log](results/verilator.log) |
| Yosys 0.52, generic synthesis and structural checks | [Cell breakdown](results/synthesis.txt) |
| Icarus replay of the synthesized netlist | [Run log](results/netlist.log) |

As a negative control, [three deliberately faulty variants](results/faults.txt) each compiled and then triggered a testbench failure. Run `python3 scripts/faults.py` to repeat this check in temporary directories. The failures in that log are expected.

Each clean execution runs the same assertions and must produce the same summary. The [versioned summary](results/summary.txt) records all three runs. Generic cell statistics can include scope metadata. They do not measure device utilization, area, power or timing.

## Reproduce on Linux

Use Python 3.10+, GNU Make, a C++ compiler and Verilator 5 with timing support. On Ubuntu 24.04 or Debian 13, from the repository root, run

```sh
sudo apt-get update
sudo apt-get install -y make g++ python3 iverilog verilator yosys gtkwave
make sim                  # Icarus and VCD
make verify               # both simulators, synthesis, gate replay and docs
gtkwave build/trace.vcd   # optional graphical inspection
```

For a fresh screenshot, install Playwright in a Python virtual environment, run `python -m playwright install chromium` and use `make capture`. The script uses system Chromium if available. It refreshes the files under `results/`.

[RTL](rtl/) contains the hardware. [Testbench](tb/bench.sv) holds the reference checks. [Scripts](scripts/) automate builds, documentation checks and trace rendering. Local outputs including `netlist.vcd` stay under ignored `build/`.

## Limits and next experiment

Local results only. No HDLBits submission or acceptance is claimed. The input streams cover each exercise individually. No board test was performed.

Add priority encoding and an FSM exercise with separate local reference models.

## Interview questions

Why does the bit reversal synthesize to wires? How can you verify each exported carry without copying the adder structure?

## References and license

[Icarus documentation](https://steveicarus.github.io/iverilog/) · [Verilator guide](https://verilator.org/guide/latest/) · [Yosys documentation](https://yosyshq.readthedocs.io/projects/yosys/en/latest/) · [MIT](LICENSE)

Related project · [Verilog-Digital-Logic-Library](https://github.com/CircuitSage25/Verilog-Digital-Logic-Library)
