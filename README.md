# FPGA FSM Implementations (VHDL)

This repository contains my VHDL implementations of the Finite State Machines developed for **Lab #5 – Elettronica dei Sistemi Digitali** at Politecnico di Torino.  
All designs target the **DE1-SoC FPGA (Cyclone V)** and explore different FSM styles, state encodings, and design methodologies.

---

## 📁 Folder Structure

All VHDL sources are stored inside the **`vhdl-codes/`** directory, organized into subfolders:

### **`vhdl-codes/one-hot-fsm/`**
FSM detecting four consecutive `1`s or four consecutive `0`s.  
Implemented with **explicit one-hot encoding** and manually derived excitation logic.

### **`vhdl-codes/mod-one-hot-fsm/`**
Modified version of the one-hot FSM where the **reset state is encoded as all zeros**, optimized for FPGA flip-flop clear behavior.

### **`vhdl-codes/two-process-fsm/`**
FSM implemented using the **two-process VHDL style**:  
- one combinational process (next-state logic)  
- one sequential process (state registers)  
The synthesis tool automatically selects the state encoding.

### **`vhdl-codes/hello-fsm/`**
FSM controlling a **pipeline of 7-bit registers** to scroll the text *"HELLO"* across the 7-segment displays (HEX5–HEX0) using the 50 MHz system clock.

---

## 🛠 Tools Used

- **Quartus Prime Lite**  
- **ModelSim / QuestaSim**  
- **DE1-SoC FPGA Board (Cyclone V 5CSEMA5F31C6)**  

---

## 📄 Laboratory Text

The original **Lab #5** document (assignment description, state diagrams, required tasks)  
is **not included** in this repository due to copyright restrictions.  
A personal copy is stored locally for reference.

---

## 📌 Notes

These VHDL files are my personal implementations of the required FSMs.  
They are intended for educational use and reference only.
