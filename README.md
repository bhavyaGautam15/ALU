My project implements a fully functional 16-Bit Arithmetic Logic Unit (ALU) using Verilog HDL. The ALU is a fundamental building block of any processor and is responsible for performing arithmetic and logical operations on binary data.
The design is modular, scalable, and suitable for integration into larger systems such as a RISC-V processor, microcontroller, or custom CPU architecture.
It supporst the following features :-
                Parameterized data width (default: 32-bit)
                Supports arithmetic, logical, and bitwise operations
                Modular design (separate functional blocks)
                Efficient combinational logic implementation
                Easy scalability and extensibility

| Opcode | Operation      | Description         |

| 0000   | ADD            | Addition (A + B)    |
| 0001   | SUB            | Subtraction (A - B) |
| 0010   | AND            | Bitwise AND         |
| 0011   | OR             | Bitwise OR          |
| 0100   | XOR            | Bitwise XOR         |
| 0101   | NOT            | Bitwise NOT (A)     |
| 0110   | SLL            | Shift Left Logical  |
| 0111   | SRL            | Shift Right Logical |
| 1000   | SLT            | Set Less Than       |
| 1001   | MUL            | Multiplication      |

Architecture :-

The ALU consists of the following modules:
1. Arithmetic Unit
Performs ADD, SUB, MUL operations
Uses combinational logic (adder/subtractor)

2. Logic Unit
Performs AND, OR, XOR, NOT operations

3. Shift Unit
Performs logical shifting (left/right)

4. Comparator Unit
Implements SLT (Set Less Than)

6. ALU Control Unit
Selects operation based on opcode
Routes output from corresponding unit
