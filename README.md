# up-down-counter
Up/Down Counter – Verilog HDL

📌 Description

An Up/Down Counter is a sequential digital circuit that increments or decrements its count based on the direction control signal.

🎯 Features

- 4-bit synchronous counter
- Up-counting and down-counting
- Reset functionality
- Prevents overflow and underflow
- Verilog HDL implementation
- Includes testbench and simulation waveform

🔧 Inputs

Signal| Width| Description
"clk"| 1 bit| Clock signal
"reset"| 1 bit| Active-high reset
"up_down"| 1 bit| "1" = Up count, "0" = Down count

🔧 Output

Signal| Width| Description
"count"| 4 bits| Current counter value

⚙️ Operation

- When "reset = 1", the counter is reset to "0".
- When "up_down = 1", the counter increments on every rising clock edge.
- When "up_down = 0", the counter decrements on every rising clock edge.
- The counter operates from "0" to "15".

🛠️ Tools Used

- Verilog HDL
- Icarus Verilog / ModelSim / Vivado
- GTKWave for waveform visualization

📂 Project Files

rtl/up_down_counter.v
testbench/tb_up_down_counter.v
simulation/waveform.png

▶️ Simulation

For Icarus Verilog:

iverilog -o counter_sim rtl/up_down_counter.v testbench/tb_up_down_counter.v
vvp counter_sim
gtkwave dump.vcd

📊 Expected Result

The counter should:

1. Reset to "0"
2. Count upward from "0" to "15"
3. Count downward when "up_down" changes to "0"
4. Wrap from "15" to "0" during up-counting
5. Wrap from "0" to "15" during down-counting

👨‍💻 Author

author: Sai teja sree 
