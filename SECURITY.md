# Security Policy

This repository (`AnasAhmadNirob/Verilog-HDL-Initial-Stage`) is an educational collection of Verilog HDL digital logic design projects (RTL modules, testbenches, state diagrams, and waveform screenshots). It has no network services, runtime backends, package dependencies, or credential handling.

> **Important:** All modules in this repository are written for learning and local simulation only. They are **not** hardened, formally verified, or intended for production hardware, safety-critical systems, or cryptographic use.

---

## Supported Versions

Because this repository is a learning portfolio rather than a versioned library or product, fixes and updates are applied only to the latest commit on the default branch.

| Version | Supported |
| --- | --- |
| Latest commit on default branch | :white_check_mark: |
| Older commits / forks | :x: |

---

## Reporting a Vulnerability or Hardware Safety Issue

If you identify a security, safety, or severe correctness issue (for example, an unintended simulation/synthesis hazard, unsafe FSM state behavior, or accidentally committed sensitive information such as personal data or local paths in screenshots or configs):

1. **Preferred:** Open a private report through GitHub's **Security Advisories** feature on this repository (`Security` tab -> `Report a vulnerability`), if enabled.
2. **Public issues (non-sensitive bugs only):** For ordinary logic bugs, simulation mismatches, or documentation issues that do not expose sensitive data, open a regular GitHub issue.
3. Please include:
   - The exact folder and file path (for example, `Traffic Light/Code/design.v`).
   - Your simulator/toolchain and version (for example, Icarus Verilog / GTKWave).
   - Minimal steps or testbench inputs to reproduce the behavior.
   - Expected behavior versus observed behavior.
   - Any suggested fix, if available.

Please allow reasonable time for review, as this is a personal academic repository maintained by a single author.

---

## Scope by Project Folder

The tables below map every project directory in this repository (using exact on-disk folder names) to its scope and primary security/safety considerations.

### 1. Combinational Logic Circuits

| Folder | Contents | Security & Safety Notes |
| --- | --- | --- |
| `2x4 Decoder/` | `decoder.v`, `decoder_tb.v` | Educational combinational logic; verify unused/enable states before synthesis. |
| `3_bit bus_and_gate/` | `and_gate_3bit.v`, `and_gate_tb.v` | Basic gate-level logic; no external interface or security boundary. |
| `4_bit bus_or_gate/` | `4bitOrGate.v`, `4bitOrGatetb.v` | Basic gate-level logic; no external interface or security boundary. |
| `4x1 MUX/` | `mux.v`, `mux_tb.v` | Educational multiplexer; no glitch/hazard protection for asynchronous control paths. |
| `4x2 Encoder/` | `encoder.v`, `encoder_tb.v` | Educational encoder; validate behavior for non-one-hot or undefined inputs. |
| `demux 1x4/` | `demux.v`, `demux_tb.v` | Educational demultiplexer; no glitch/hazard protection. |
| `NAND,NOR,NOT,XNOR gate/` | `gates.v`, `gates_tb.v` | Basic gate implementations; simulation only. |
| `xorgate3bit bus/` | `xor_gate.v`, `xor_gate_tb.v` | Basic gate implementation; simulation only. |
| `BCD to SEVEN Seg/` | `sevenSeg.v`, `sevenSeg_tb.v` | Display decoding logic; confirm handling of invalid BCD inputs (`4'd10`–`4'd15`) if reused. |
| `Binary To Gray And Gary to Binary Converter/` | `b2g.v`, `b2g_tb.v`, `g2b.v`, `g2b_tb.v` | Combinational code converters; **not** a complete clock-domain crossing (CDC) synchronizer by themselves. |
| `Parity Generator & Checker/` | `Even Parity Checker/`, `Even parity Generator/`, `Odd parity checker/`, `Odd parity generator/` | Single-bit parity detects odd numbers of bit errors only. It provides **no** error correction, multi-bit error guarantee, or cryptographic integrity/authentication. |

### 2. Arithmetic Circuits

| Folder | Contents | Security & Safety Notes |
| --- | --- | --- |
| `BCD adder/` | `design.v`, `test.v` | Educational decimal addition; validate behavior for non-BCD inputs (`> 9`). |
| `CLA Logic/` | `cla.v`, `cla_tb.v` | Educational carry look-ahead logic; no fault tolerance or formally verified bounds. |
| `Ripple Carry Adder using full adder/` | `rippleAdder.v`, `rippleAdderTb.v` | Educational adder; not timing-closed for production targets. |
| `Substraction 2s Complement 8bit/` | `subs.v`, `subs_tb.v` | 8-bit 2's complement subtraction exposing `diff` and unsigned `borrow` (`~y`). No signed overflow flag or exception handling. |
| `8Bit ALU/` | `ALU_8bit.v`, `ALU_8_tb.v` | 8-bit unsigned ALU (`sel` `0`–`7`) with `carry` and `zero` flags. Subtraction (`sel=3'd1`) uses raw borrow semantics in `carry`, and no signed overflow flag is provided; do not use for security-sensitive or safety-critical computation without formal verification. |

### 3. Sequential Circuits

| Folder | Contents | Security & Safety Notes |
| --- | --- | --- |
| `Flip Flop(s)/` | `D ff/`, `JK ff/`, `SR Latch/`, `SR ff/`, `T ff/` | Educational storage elements; not hardened against metastability, setup/hold violations, or single-event upsets. |
| `Counter/` | `Down Counter/` (`Asynchonous/`, `Synchronous/`), `Jhonson Counter/`, `Ring counter/`, `Ripple counter/`, `Up Counter/` (`Asynchronous clk/`, `Synchronous Clk/`), `Up_Down counter/` | Educational counters. Asynchronous/ripple counters are prone to skew and transient glitches and should not directly drive glitch-sensitive control logic. |
| `Mod_N Counter/` | `design.v`, `test.v` | Parameterized modulo-N counter (`N=10, W=4`). Contains no compile-time parameter check enforcing `N >= 1` and `N <= 2**W`; invalid parameters can cause wrap/comparison bugs. |
| `8bit LFSR/` | `design.v`, `test.v` | Fixed-tap (`q[7]^q[5]^q[4]^q[3]`), fixed-seed (`8'b1`) linear feedback shift register. **Completely predictable and NOT cryptographically secure**—never use for keys, nonces, tokens, or security-sensitive randomness. Also uses a blocking assignment (`q={q[6:0],feedback};`) inside a clocked `always` block, which can cause simulation/synthesis mismatches if modified or chained. |
| `SISO,PISO,SISO,PIPO Shift Register/` | `PIPO/`, `PISO/`, `SIPO/`, `SISO/` | Educational shift registers; no parity, framing, or zeroization guarantees. |
| `Universal Shift Register 8bit/` | `design.v`, `test.v` | Educational multi-mode shift register; no built-in secret zeroization or fault detection. |

### 4. Finite State Machines (FSM)

| Folder | Contents | Security & Safety Notes |
| --- | --- | --- |
| `Moor Sequence Detector 101 (Overlapping)/` | `Code/`, `State Diagram/`, `Wave Shape/` | Educational 4-state Moore FSM with reset to `s0` and `default: next=s0;`. Not hardened against fault injection, glitching, or side-channel attacks. |
| `Toggle FSM/` | `Code/`, `State Diagram/`, `Wave Shape/` | Educational 2-state FSM (`OFF`/`ON`). Its `case (state)` block has no `default` branch; explicit recovery handling is recommended if adapted for real hardware. |
| `Traffic Light/` | `Code/`, `State Diagram/`, `Wave Shape/` | Educational 3-state FSM (`Green`, `Yellow`, `Red`) with reset and `default` fallback to `Red` (`3'b100`). **Simulation only**—lacks real-world timing interlocks, conflict monitoring, sensor validation, and hardware fail-safes. Never deploy in physical traffic control or safety-critical systems. |

### 5. Data Manipulation Circuits

| Folder | Contents | Security & Safety Notes |
| --- | --- | --- |
| `Barrel Shifter 8 bit/` | `8bit Barrel shift left/`, `8bit Barrel shift right/` | Educational combinational shifters; not evaluated for constant-time or side-channel-resistant hardware execution. |

---

## Screenshots and Visual Artifacts

The FSM folders (`Moor Sequence Detector 101 (Overlapping)/`, `Toggle FSM/`, and `Traffic Light/`) include PNG images under `State Diagram/` and `Wave Shape/`. When contributing new screenshots, crop out usernames, desktop paths, browser tabs, tokens, or other personal/identifying information before committing.

---

## Safe Local Simulation Practices

- **Review before running:** Inspect any third-party Verilog source or testbench before compiling or executing it, especially system tasks (`$system`, file I/O) or unbounded loops in testbenches.
- **Keep generated artifacts untracked:** Follow [`.gitignore`](.gitignore) so local binaries, waveforms, logs, and editor settings (`*.vcd`, `*.exe`, `*.out`, `*_sim`, `simv`, `out`, `*.gtkw`, `*.log`, `.vscode/`) are not committed.
- **No secrets in HDL:** Do not embed real keys, credentials, or proprietary RTL in designs or testbenches.
- **Out-of-scope reports:** Vulnerabilities in third-party simulators/viewers (e.g., Icarus Verilog, GTKWave, ModelSim, Vivado) or GitHub itself should be reported to their respective maintainers.

---

## Disclaimer

This repository is provided **"as is"** under the terms of the [MIT License](LICENSE), without warranty of any kind, express or implied.
