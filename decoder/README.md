# 2-to-4 Decoder Using Verilog

## Project Description

This project implements a **2-to-4 Decoder** using Verilog HDL.

A decoder is a combinational logic circuit that converts a binary input into a corresponding one-hot output.

This project has:

* 2 input lines
* 1 enable input
* 4 output lines

When the decoder is enabled, exactly one output is HIGH depending on the binary input.

## Project Structure

```text
2-to-4-decoder/
├── decoder_2to4.v
├── decoder_2to4_tb.v
└── README.md
```

## Inputs

| Signal   |  Width | Description         |
| -------- | -----: | ------------------- |
| `A`      | 2 bits | Binary input        |
| `Enable` |  1 bit | Enables the decoder |

## Output

| Signal |  Width | Description            |
| ------ | -----: | ---------------------- |
| `Y`    | 4 bits | One-hot decoded output |

## Working Principle

When `Enable = 0`, all outputs are LOW:

```text
Y = 0000
```

When `Enable = 1`, the output depends on the 2-bit input.

```text
A = 00 → Y = 0001
A = 01 → Y = 0010
A = 10 → Y = 0100
A = 11 → Y = 1000
```

## Truth Table

| Enable | A1 | A0 | Y3 | Y2 | Y1 | Y0 |
| ------ | -- | -- | -- | -- | -- | -- |
| 0      | X  | X  | 0  | 0  | 0  | 0  |
| 1      | 0  | 0  | 0  | 0  | 0  | 1  |
| 1      | 0  | 1  | 0  | 0  | 1  | 0  |
| 1      | 1  | 0  | 0  | 1  | 0  | 0  |
| 1      | 1  | 1  | 1  | 0  | 0  | 0  |

## Logic Equations

The four outputs can be represented as:

```text
Y0 = Enable · A1' · A0'
Y1 = Enable · A1' · A0
Y2 = Enable · A1  · A0'
Y3 = Enable · A1  · A0
```

## Example

For:

```text
Enable = 1
A = 10
```

The corresponding output is:

```text
Y = 0100
```

Therefore, only `Y2` is HIGH.

## Expected Output

```text
Time = 0 ns  | Enable = 0 | A = 00 | Y = 0000
Time = 10 ns | Enable = 1 | A = 00 | Y = 0001
Time = 20 ns | Enable = 1 | A = 01 | Y = 0010
Time = 30 ns | Enable = 1 | A = 10 | Y = 0100
Time = 40 ns | Enable = 1 | A = 11 | Y = 1000
Time = 50 ns | Enable = 0 | A = 00 | Y = 0000
```

## Expected Waveform

```text
Time(ns)     0       10      20      30      40      50
             |        |       |       |       |       |

Enable       0        1       1       1       1       0

A            00       00      01      10      11      00

Y            0000     0001    0010    0100    1000    0000
```

## Simulation Using Icarus Verilog

Compile the Verilog files:

```bash
iverilog -o decoder_sim decoder_2to4.v decoder_2to4_tb.v
```

Run the simulation:

```bash
vvp decoder_sim
```

## Generate Waveform

The testbench generates:

```text
decoder_2to4.vcd
```

Open the waveform using GTKWave:

```bash
gtkwave decoder_2to4.vcd
```

Add these signals:

```text
Enable
A
Y
```

## Applications

Decoders are commonly used in:

* Memory address decoding
* Data routing
* Instruction decoding
* Digital display systems
* Microprocessors
* Control circuits
* Demultiplexing applications

## Conclusion

The 2-to-4 decoder successfully converts a 2-bit binary input into a corresponding one-hot 4-bit output.

When enabled, exactly one output is HIGH for each input combination. When disabled, all outputs remain LOW.

This project demonstrates the basic operation of combinational decoder circuits using Verilog HDL.
