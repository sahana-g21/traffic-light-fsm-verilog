Traffic Light Controller — Moore FSM in Verilog

A synchronous Finite State Machine (FSM) implementing a 3-state traffic light controller (RED → GREEN → YELLOW → RED), designed in Verilog, verified with a self-checking testbench, and synthesized using Cadence Genus.

📌 Overview

This project implements a classic Moore-type FSM that cycles a traffic light through three states — RED, GREEN, and YELLOW — with each state held for a specific number of clock cycles before automatically transitioning to the next. It's a foundational digital design exercise that demonstrates state-machine design, synchronous reset handling, and timed-state control using a counter.

## ⚙️ Features

- 3-state Moore FSM: `RED_STATE`, `GREEN_STATE`, `YELLOW_STATE`
- Synchronous state register with **asynchronous active-high reset**
- Internal cycle counter controlling how long each state is held (RED: 4 clocks, GREEN: 4 clocks, YELLOW: 2 clocks)
- Fully combinational next-state and output logic (classic 3-always-block FSM style)
- `default` case in both next-state and output logic for safety against unreachable/undefined states

📂 Files
- fsm.v
- tb_fsm.v

🖥️ Tools Used

- Language: Verilog (IEEE 1364)
- Simulation: Cadence NCLaunch / SimVision (Xcelium)
- Synthesis: Cadence Genus (RTL-to-Gate)

🧠 RTL Code

<img width="4080" height="3072" alt="fsm1" src="https://github.com/user-attachments/assets/94fd8f2c-56b1-486a-b378-54a1ae1c7957" />
<img width="3072" height="4080" alt="fsm2" src="https://github.com/user-attachments/assets/10a1bd8b-f7b3-47d7-950f-dca90ba0bc9c" />

✍🏻 Testbench Code

<img width="4080" height="3072" alt="tb_fsm" src="https://github.com/user-attachments/assets/209dc58f-9d15-40c5-815a-bd816a1da3fd" />

✅ Verification Summary

The testbench:
1. Asserts rst for 20 ns, then releases it
2. Lets the FSM free-run for 300 ns, cycling through RED → GREEN → YELLOW repeatedly
3. Uses $monitor to continuously log clk, rst, and all three light outputs on every change, for easy visual/manual verification against expected timing

📈 Simulation Waveform

<img width="4080" height="2394" alt="Simulation_waveform" src="https://github.com/user-attachments/assets/750317f8-4f00-4b57-9757-f25031512ef9" />

📊 Synthesis Result Summary

Synthesis Netlist

<img width="4080" height="2387" alt="Synthesis_netlist" src="https://github.com/user-attachments/assets/4aff1b73-645d-4d68-b789-ec2cc0366b24" />

Power and Area report

<img width="4080" height="3072" alt="Power_and_area_report" src="https://github.com/user-attachments/assets/a3e8f7bc-ade9-4061-901b-01d4a60eb374" />

Timing report

<img width="4080" height="3072" alt="timing_report" src="https://github.com/user-attachments/assets/0a3ff832-bb31-4633-92ab-0988cde9b555" />

Gate report

<img width="4080" height="3072" alt="gate_report" src="https://github.com/user-attachments/assets/dad12697-b443-4cfb-84cb-38efb833c14b" />

🎯 Why This Project

Built to demonstrate core FSM design skills — a fundamental digital design pattern used everywhere from simple controllers like this to complex protocol engines and CPU control units. This project specifically shows the standard 3-always-block Moore FSM coding style, synchronous timing control via an internal counter, and proper reset handling — all directly transferable to more complex control-logic design.


📖 Author

Sahana — ECE graduate, VTU. VLSI Design & Verification (Verilog/SystemVerilog, Cadence, ModelSim).
