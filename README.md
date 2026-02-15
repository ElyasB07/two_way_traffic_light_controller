# 🚦 Two-Way Traffic Light Controller (Verilog, DE10-Lite FPGA)

## Introduction
This project implements a two-way traffic light controller using **Verilog HDL** on the **DE10-Lite FPGA board**. The system controls two perpendicular traffic directions and follows a realistic timed traffic sequence using a Finite State Machine (FSM).

---

## Design Analysis
The system is designed using a six-state Finite State Machine (FSM) to control traffic light transitions. A clock divider generates a 1 Hz signal from the 50 MHz FPGA clock to ensure accurate timing.

### Traffic Light Timing
- **Green:** 10 seconds  
- **Yellow:** 4 seconds  
- **All Red:** 2 seconds  

Each direction completes its full cycle before switching to the opposite direction.

### FSM States
1. `A_GREEN`  
2. `A_YELLOW`  
3. `ALL_RED1`  
4. `B_GREEN`  
5. `B_YELLOW`  
6. `ALL_RED2`  

---

## Procedure
1. The 50 MHz clock is divided to generate a 1 Hz timing signal.  
2. The FSM transitions between traffic states based on timing.  
3. External LEDs represent Red, Yellow, and Green lights.  
4. Remaining time is displayed on HEX0 and HEX1.  
5. The reset button returns the system to the initial state.

---

## Results
The system was successfully implemented and tested on the DE10-Lite FPGA board. All state transitions, timing intervals, LED outputs, and countdown displays operated correctly in real time.  

