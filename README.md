# 32-Bit ALU Design and Verification using SystemVerilog

## Overview

This project implements a 32-bit Arithmetic Logic Unit (ALU) and verifies its functionality using a class-based SystemVerilog testbench.

The ALU supports four arithmetic and logical operations and generates status flags based on the operation performed.

A modular verification environment is developed using SystemVerilog classes, mailboxes, virtual interfaces, and constrained randomization.

## ALU Specifications

The ALU accepts two 32-bit operands (`a` and `b`) and a 2-bit operation selector (`alu_op`).

| ALU Operation | Opcode | Description |
|:---|:---:|:---|
| Addition | `2'b00` | A + B |
| Subtraction | `2'b01` | A - B |
| Bitwise AND | `2'b10` | A & B |
| Bitwise OR | `2'b11` | A \| B |

### Status Flags

| Flag | Description |
|:---:|:---|
| N (Negative) | Indicates whether the most significant bit of the result is 1. |
| Z (Zero) | Indicates whether the result is zero. |
| C (Carry) | Indicates carry-out during addition and follows the defined borrow convention during subtraction. |
| V (Overflow) | Indicates signed arithmetic overflow during addition or subtraction. |

## Verification Architecture

The project uses a modular class-based testbench consisting of the following components:

### 1. Transaction
- Defines input operands, operation selector, and output status flags.
- Uses random variables to generate stimulus.
- Uses `randc` for the operation selector to cycle through all four operations.

### 2. Generator
- Creates randomized transaction objects.
- Sends transactions to the driver through a mailbox.

### 3. Driver
- Receives transactions from the generator.
- Drives ALU inputs through a virtual interface.
- Synchronizes stimulus with the negative clock edge.

### 4. Monitor
- Samples ALU inputs and outputs at the positive clock edge.
- Captures the result and status flags.
- Sends collected transactions to the scoreboard.

### 5. Scoreboard
- Independently calculates expected ALU results and status flags.
- Compares expected values against actual DUT outputs.
- Reports PASS or FAIL for each transaction.

### 6. Environment
- Instantiates and connects the generator, driver, monitor, and scoreboard.
- Uses mailboxes for communication between verification components.
- Runs verification components concurrently using `fork-join`.

## Verification Architecture Diagram

```text
              Generator
                  |
                  | gen2drive mailbox
                  v
                Driver
                  |
                  v
               32-bit ALU
                  |
                  v
                Monitor
                  |
                  | mon2scr mailbox
                  v
              Scoreboard
                  |
                  v
             PASS / FAIL
```

## Concepts Implemented

- SystemVerilog classes and object creation
- Random and cyclic randomization (`rand`, `randc`)
- Mailbox-based communication
- Virtual interfaces and modports
- Class-based testbench architecture
- Transaction-based stimulus generation
- Functional checking using a scoreboard
- Concurrent execution using `fork-join`
- Signed overflow and carry flag verification

## Output
![Console Output](./images/console_output.png)

## Tools Used

- SystemVerilog
- Xilinx Vivado Simulator (XSim)

## Future Improvements

- Add functional coverage to measure verification completeness.
- Introduce directed test cases for arithmetic boundary conditions.
- Add constrained-random stimulus for corner-case verification.
- Implement SystemVerilog Assertions (SVA).
- Extend the verification environment with additional ALU operations.

## Learning Outcomes

Through this project, I explored the fundamentals of class-based SystemVerilog verification and learned how to build a modular testbench that separates stimulus generation, DUT driving, signal monitoring, and functional checking.

This project serves as a foundation for further exploration of functional verification methodologies, including UVM.