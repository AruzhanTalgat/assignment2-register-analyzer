# Assignment 2: Register and Memory Operations Analyzer

## A. Project Overview

This project demonstrates the main concepts of x86-64 Assembly Language using NASM and SASM.

The purpose of this assignment is to understand processor registers, memory addressing modes, processor flags, and bitwise operations.

The program implements:
- General-purpose register operations.
- Register size relationships.
- Different memory addressing modes.
- Processor flag experiments.
- Bitwise AND, OR, XOR, and NOT operations.

## B. Register Organization

### General-Purpose Registers

General-purpose registers are used to store data and perform calculations.

The program demonstrates the use of:
- RAX – accumulator register.
- RBX – base register.
- RCX – counter register.
- RDX – data register.

### Register Size Relationships

The RAX register has different parts:
- RAX – 64-bit register.
- EAX – lower 32 bits.
- AX – lower 16 bits.
- AH – higher 8 bits of AX.
- AL – lower 8 bits of AX.

The program demonstrates how modifying a smaller register affects the larger register.

When a value is written to EAX, the upper 32 bits of RAX are automatically cleared to zero.

### Special-Purpose Registers

| Register | Purpose |
|---|---|
| RIP | Stores the address of the next instruction. |
| RFLAGS | Stores processor status flags. |
| RSP | Points to the top of the stack. |
| RBP | Used as a base pointer for stack frames. |
| CS | Code segment register. |
| DS | Data segment register. |
| SS | Stack segment register. |
| ES | Extra segment register. |

RIP changes as the processor executes instructions. RSP manages the stack, while RFLAGS stores information about arithmetic and logical operations.

### Screenshots

![Register experiment 1](docs/screenshots/registers1.png)

![Register experiment 2](docs/screenshots/registers2.png)

![Register experiment 3](docs/screenshots/registers3.png)

## C. Addressing Modes

The program demonstrates several addressing modes.

### Register Addressing

```asm
mov rax, rbx
```

Copies the value from RBX into RAX.

### Immediate Addressing

```asm
mov rcx, 100
mov rdx, 0x1234
```

Loads constant values directly into registers.

### Direct Memory Addressing

```asm
mov rax, [numbers]
```

Accesses the first element of the numbers array directly.

### Register Indirect Addressing

```asm
lea rbx, [numbers]
mov rax, [rbx]
```

Uses RBX to store the memory address of the array.

### Based-Indexed Addressing

```asm
mov rax, [rbx + rcx*8]
```

Uses a base register, an index register, and a scale factor.

The scale factor is 8 because each array element is a 64-bit value (8 bytes).

### Displacement Addressing

The program accesses different array elements using offsets:

- `[rbx + 8]` – second element.
- `[rbx + 16]` – third element.
- `[rbx + 32]` – fifth element.

### Screenshots

![Addressing mode 1](docs/screenshots/addressing1.png)

![Addressing mode 2](docs/screenshots/addressing2.png)

![Addressing mode 3](docs/screenshots/addressing3.png)

![Addressing mode 4](docs/screenshots/addressing4.png)

## D. Processor Flags

Processor flags indicate the results of arithmetic operations.

The program demonstrates four important flags:

- **ZF (Zero Flag):** Set when the result of an operation is zero.
- **CF (Carry Flag):** Indicates an unsigned carry or borrow.
- **SF (Sign Flag):** Represents the sign of the result.
- **OF (Overflow Flag):** Indicates signed integer overflow.

### Flag Experiments

| Operation | Result | ZF | CF | SF | OF |
|---|---|---:|---:|---:|---:|
| 25 - 25 | 0 | 1 | 0 | 0 | 0 |
| 3 - 5 (16-bit) | 0xFFFE | 0 | 1 | 1 | 0 |
| 127 + 1 (8-bit) | 0x80 | 0 | 0 | 1 | 1 |

The Zero Flag is set when the result is zero.

The Carry Flag indicates an unsigned borrow in the subtraction experiment. The Sign Flag is set because the result has its most significant bit equal to 1.

The Overflow Flag is set when the result cannot be represented as a signed 8-bit integer. Adding 1 to 127 produces 0x80, which represents -128 in signed 8-bit format.

### Debugger Verification

The flags were inspected in the SASM debugger using breakpoints after each arithmetic operation. The RFLAGS register is displayed as EFLAGS in the debugger.

### Screenshots

![Zero Flag](docs/screenshots/flags1.png)

![Carry and Sign Flags](docs/screenshots/flags2.png)

![Overflow Flag](docs/screenshots/flags3.png)

## E. Bitwise Operations

Bitwise operations work with individual bits of binary numbers.

The program uses two operands:

- `bit_a = 0x3C` (00111100)
- `bit_b = 0x0F` (00001111)

### AND

Result: `0x0C` (00001100)

AND sets a bit to 1 only when both corresponding bits are 1.

### OR

Result: `0x3F` (00111111)

OR sets a bit to 1 when at least one corresponding bit is 1.

### XOR

Result: `0x33` (00110011)

XOR sets a bit to 1 when the corresponding bits are different.

### NOT

Result: `0xC3` (11000011)

NOT reverses every bit: 0 becomes 1 and 1 becomes 0.

### Screenshots

![AND operation](docs/screenshots/bitwise1.png)

![OR operation](docs/screenshots/bitwise2.png)

![XOR operation](docs/screenshots/bitwise3.png)

![NOT operation](docs/screenshots/bitwise4.png)

## F. Instructions to Compile and Run

### Environment

- Operating System: Windows
- Assembler: NASM
- IDE and Debugger: SASM
- Architecture: x86-64

### Steps

1. Open SASM.
2. Select NASM as the assembler.
3. Select x86-64 architecture.
4. Open `register_analyzer.asm` from the `src` folder.
5. Click Build to compile the program.
6. Click Run to execute it.
7. Use Debug mode and breakpoints to inspect registers, memory, and processor flags.

### Source File

`src/register_analyzer.asm`

## G. Reflection

During this assignment, I learned how general-purpose registers store and process data in x86-64 Assembly. I also learned how different register sizes are connected and how changing a smaller part of a register can affect the complete register.

I practiced different addressing modes and understood how base addresses, indexes, scale factors, and displacements are used to access memory. I also learned how processor flags describe the results of arithmetic operations and how bitwise instructions manipulate individual bits. One of the main challenges was using the SASM debugger to inspect register values and processor flags. This assignment helped me better understand how low-level programs work.