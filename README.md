## Simulation and Verification Results

The 32-bit single-cycle RISC-V processor was simulated using Icarus Verilog, with GTKWave available for waveform inspection. An integrated testbench was developed to verify instruction execution, register updates, data memory operations, conditional branching, and jump behavior.

The test program verified the following operations:

- **Immediate arithmetic:** Loaded the values 5 and 10 into registers x1 and x2 using ADDI instructions.
- **Arithmetic execution:** Added x1 and x2 and stored the result, 15, in x3.
- **Store operation:** Stored the value in x3 at data memory address 0.
- **Load operation:** Retrieved the stored value and wrote 15 into x4.
- **Conditional branch:** Executed a BNE instruction and verified the expected branch flow.
- **Jump operation:** Executed JAL and verified that the return address, 32 (0x20), was written into x5.

**Result:** All six automated testbench checks passed. This demonstrates correct execution of the tested instruction sequence and integration of the processor's main datapath components.

**Tools used:** Verilog HDL, Icarus Verilog, GTKWave, and Visual Studio Code.
