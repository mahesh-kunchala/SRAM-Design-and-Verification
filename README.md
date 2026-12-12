# SRAM Design and Functional Verification using SystemVerilog

## 1. Project Overview

This project focuses on the design and functional verification of a 16 × 8 single-port synchronous SRAM using SystemVerilog.

The RTL design implements memory read and write operations with synchronous reset functionality. A SystemVerilog-based testbench is developed to verify the functionality of the SRAM through directed and randomized test scenarios.

## 2. Design Specifications

| Parameter | Specification |
|---|---|
| Memory Type | Single-Port SRAM |
| Memory Depth | 16 locations |
| Data Width | 8 bits |
| Address Width | 4 bits |
| Total Capacity | 128 bits |
| Reset | Active-High Synchronous Reset |
| Operation | Read and Write |
| Design Language | SystemVerilog |
| Simulation Tool | QuestaSim |

## 3. Verification Methodology

A modular SystemVerilog testbench was developed with the following components:

- **Transaction:** Defines the stimulus information.
- **Generator:** Generates directed and randomized transactions.
- **Driver:** Drives transactions to the DUT through a virtual interface.
- **Monitor:** Observes DUT inputs and outputs.
- **Scoreboard:** Compares DUT responses against a reference memory model.
- **Coverage:** Measures functional coverage using covergroups and coverpoints.
- **Environment:** Connects and manages the testbench components.
- **Test:** Controls the verification execution.
- **Top Module:** Instantiates the DUT and testbench.

Mailboxes are used for communication between generator, driver, monitor and scoreboard components.

## 4. Verification Scenarios

The following scenarios were considered:

- Reset and idle conditions.
- Writing and reading all memory addresses.
- Simultaneous read and write conditions.
- Reset with read/write enables.
- Reading memory after reset.
- Writing zero and maximum data values.
- Overwriting existing memory locations.
- Repeated read operations.
- Address independence checks.
- Pattern-based testing using AA, FF, 0F and F0.
- Walking-1 and walking-0 data patterns.

## 5. Functional Coverage

Functional coverage was implemented using SystemVerilog covergroups, coverpoints and cross coverage.

The coverage model tracks the defined verification scenarios and combinations of relevant control signals.

**Reported Functional Coverage: 100%**

![SRAM Functional Coverage](Results/functional_coverage.png)

## 6. Simulation Results

The SystemVerilog testbench executed a total of 122 transactions.

| Result | Count |
|---|---:|
| Total Transactions | 122 |
| Passed | 122 |
| Failed | 0 |

**Simulation Status: PASSED**

Detailed simulation output is available in `Results/full_simulation_log.txt`.

## 7. Tools and Technologies

- SystemVerilog
- QuestaSim
- Functional Coverage
- Object-Oriented Testbench Architecture
- Mailboxes and Virtual Interfaces

## 8. Project Outcome

Successfully implemented a 16 × 8 synchronous SRAM design and developed a modular SystemVerilog verification environment.

The verification environment exercised memory operations, reset conditions, boundary cases and different data patterns.

The simulation completed with **122 passed transactions and zero failures**, achieving **100% reported functional coverage**.
