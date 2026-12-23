# 2-Bit Arithmetic Logic Unit (ALU) | Verilog HDL

\<p align="center">   \<strong>A Combinational RTL Design Project\</strong>   \<br>   Designed and simulated using Verilog HDL \</p>

---

## Overview

A 2-bit combinational ALU designed using Verilog HDL, supporting eight arithmetic, logical, and bit-shifting operations. The design also generates five status flags to represent important arithmetic and result conditions.

## Features

- 8 operations selected using a 3-bit opcode.
- 2-bit input and output data paths.
- Arithmetic operations: Addition and Subtraction.
- Logical operations: AND, OR, XOR, and NOT.
- Logical left and right shift operations.
- Five status flags: Carry, Borrow, Zero, Sign, and Overflow.
- Testbench-based functional verification.

## Operation Table

| Opcode | Operation   | Description |
| :----: | :---------- | :---------- |
|  `000` | ADD         | A + B       |
|  `001` | SUB         | A - B       |
|  `010` | AND         | A & B       |
|  `011` | OR          | A \| B      |
|  `100` | XOR         | A ^ B       |
|  `101` | NOT         | \~A         |
|  `110` | Left Shift  | A << 1      |
|  `111` | Right Shift | A >> 1      |

## Status Flags

|           Flag          | Function                                                             |
| :---------------------: | :------------------------------------------------------------------- |
|    Carry (`Carry_f`)    | Indicates carry-out during unsigned addition.                        |
|   Borrow (`Borrow_f`)   | Indicates borrow during unsigned subtraction.                        |
|     Zero (`Zero_f`)     | Set when the ALU output is `00`.                                     |
|     Sign (`Sign_f`)     | Represents the most significant bit of the result.                   |
| Overflow (`overflow_f`) | Indicates signed arithmetic overflow during addition or subtraction. |

## RTL Design Details

- **Design type:** Combinational logic
- **HDL:** Verilog
- **Data width:** 2 bits
- **Opcode width:** 3 bits
- **Number of operations:** 8
- **Verification:** Verilog testbench simulation

## Project Structure

```text
ALU_2bit_Basic/
│
├── alu2b.v
├── alu2b_tb.v
└── README.md
```

## Simulation & Verification

The design was simulated using **Icarus Verilog**, with waveform analysis using **GTKWave**.

### 1. Compile

```bash
iverilog -o alu_sim alu2b.v alu2b_tb.v
```

### 2. Run Simulation

```bash
vvp alu_sim
```

### 3. View Waveforms

```bash
gtkwave alu2b.vcd
```

## Tools & Technologies

- Verilog HDL
- Icarus Verilog
- GTKWave
- Visual Studio Code

## Key Learning Outcomes

- Combinational RTL design using Verilog.
- Opcode-based operation selection.
- Arithmetic and bitwise logic implementation.
- Signed and unsigned arithmetic behavior.
- Carry, borrow, and overflow generation.
- Functional verification using testbenches.
- Simulation waveform analysis.

## Future Improvements

- Extend the ALU to support wider data paths.
- Add comparison operations.
- Introduce additional arithmetic and logical instructions.
- Explore synthesis and RTL schematic analysis using Yosys.

---

## Author

**Mokshita Khote**

B.Tech – Electronics & Telecommunications Engineering

Shri Govindram Seksaria Institute of Technology and Science (SGSITS), Indore



