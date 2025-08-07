# Single cycle RISC-V processor

This repository demonstrates the implementation of a single-cycle RISC-V processor, inspired by the documentation from the textbook, "Computer Organization and Design: RISC-V Edition". The microarchitecture implemented supports the base ISA of RV32-I, specifically the R, I, S and B type instructions. Each instruction takes one clock cycle to get executed. The operating clock frequency of this type of processor is dependent on the slowest instruction (load type instruction; as it goes through all 5 stages of execution i.e. Fetch, Decode, Execute, Memory-Access and Write-back stages).


## Microarchitecture diagram (Fig. 4.17 from textbook)

![Image](https://github.com/user-attachments/assets/dbaf9ebb-3881-4d40-b955-b22a5572768c)
