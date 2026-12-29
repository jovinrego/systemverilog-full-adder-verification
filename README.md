# Full-adder verification in SystemVerilog

A gate-level one-bit full adder with a class-based SystemVerilog testbench. The [original EDA Playground project](https://edaplayground.com/x/iLb9) contains the same ten source files.

[Design](rtl/design.sv) · [Testbench](tb/testbench.sv) · [Environment](tb/environment.sv) · [Scoreboard](tb/scoreboard.sv)

## Simulation hierarchy

The top module instantiates the interface, DUT and test program. The program constructs the environment and its four class objects at runtime.

```text
testbench
├── intff (intf)                shared interface
├── FA (full_adder)             device under test
│   ├── x1 (xor)               sum
│   ├── a1, a2, a3 (and)       pairwise products
│   └── o1 (or)                carry
└── tst (test)                  program
    └── env (environment)
        ├── gen (generator)
        ├── drv (driver)
        ├── mon (monitor)
        └── scb (scoreboard)
```

The generator randomizes a [transaction](tb/transaction.sv) and sends it through the `gen2drv` mailbox. The driver applies the inputs through `intff`. The monitor samples the interface and sends observations through `mon2scb`. The scoreboard checks both equations.

```systemverilog
sum   = a ^ b ^ c;
carry = (a & b) | (b & c) | (c & a);
```

## Run with Synopsys VCS

From the repository root, compile only the design and top-level testbench. The testbench includes the interface and test program. The test program includes the environment, which includes the remaining classes.

```sh
vcs -full64 -sverilog -timescale=1ns/1ps +incdir+tb rtl/design.sv tb/testbench.sv -top testbench -o simv
./simv
```

Alternatively, open the linked playground and select **Run**. Inspect the scoreboard messages and `dump.vcd`.

## What the original test checks

The driver schedules four transactions without waiting between them. The monitor samples every `#1`, so it can read the final input four times. The exported VCS 2025.06 waveform showed one stable combination, `abc = 100`, with `sum = 1` and `carry = 0`. This result is correct for that input. Four scoreboard messages do not establish coverage of all eight input combinations.
