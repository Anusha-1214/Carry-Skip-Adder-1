# 8-Bit Carry Skip Adder

## Description

This project implements an 8-bit Carry Skip Adder using Verilog HDL.

A Carry Skip Adder improves addition speed by allowing the carry
to bypass a block when all bits in that block are in propagate mode.

## Architecture

The 8-bit adder is divided into two 4-bit blocks:

Block 1:
Bits 0 to 3

Block 2:
Bits 4 to 7

Each block uses propagate logic to determine whether the carry
can skip the block.

## Files

- carry_skip_adder.v
- carry_skip_adder_tb.v
- README.md

## Tools Used

- Verilog HDL
- VS Code
- Icarus Verilog
- GitHub

## Compilation

```bash
iverilog -o csa_skip_sim carry_skip_adder.v carry_skip_adder_tb.v
