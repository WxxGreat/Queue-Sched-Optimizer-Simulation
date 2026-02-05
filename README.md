------

# Modeling and Scheduling Optimization for Multi-Stage Production System

    This is a course final project for 01HZPQW -
    Optimization and Simulation for Industrial Automation (OSIA)
    in Mechatronics Engineering at Politecnico di Torino.

 [TOC]

## **Project Description**

This project focuses on the modeling, simulation, and optimization of a **three-stage stochastic processing pipeline** typical in industrial automation and distributed computing. 

The system is modeled as a closed-loop queuing network consisting of multiple CPUs and GPUs (modeled as generic processing units) with feedback loops and finite buffer capacities. The goal is to evaluate system stability (ergodicity) under stochastic workloads and optimize task scheduling for deterministic batch processing using **Mixed-Integer Linear Programming (MILP)**.





## 2. System Architecture

The architecture is a three-stage serial-parallel hybrid pipeline:

1. **Stage 1 (Preprocessing):** A single-server queue ($M/M/1$) handling initial task arrival.
2. **Stage 2 (Main Processing):** Two parallel servers with finite capacity ($M/M/1/K$) and configurable routing policies.
3. **Stage 3 (Refinement/Post-processing):** A single-server queue with finite capacity ($M/M/1/K$).
4. **Feedback Loop:** A probabilistic feedback mechanism where tasks have a probability $1-p_A$ of being rejected and re-entering Stage 1 for re-processing. (Only in scenario 1)

You can see more details here: 

**[Project_Requirements.pdf](./Project_Requirement.pdf)**: Detailed functional and technical requirements for the system simulation.





## 3. Different Scenarios in Project

### B Scenario: Batch Scheduling Optimization (will use MILP)

For a fixed batch of $N$ tasks with known processing times, the problem is treated as a Combinatorial Optimization task:

- Mathematical Modeling: Formulated as a **MILP** problem. (To consider a machine with a three-stage assembly line)

**[Agent Optimization Constraints](./2.Agent_scenario/Agent_OPT.md): Detailed documentation on the MILP constraints.** (*Written in Chinese*)



### A Scenario: Stochastic Performance & Buffer Design

In a continuous-flow with *Poisson arrivals*, the project explores the minimum hardware requirements to maintain system stability:

- **Routing Strategy Comparison:** Evaluates system performance under three policies:

  > 1. **Uniform Distribution:** Random 50/50 split between parallel units.
  > 2. **Join-the-Shortest-Queue:** Dynamic routing based on real-time load balancing.
  > 3. **Resource Pooling:** Merging parallel units into a single multi-server queue ($M/M/2/K$).

- **Optimization Goal:** Determine the minimum buffer capacities ($K_G, K_C$) required to ensure the network remains ergodic.





## 4. Technical Implementation

- **Simulation Environment:** Matlab R2024b / Simulink (SimEvents).
- **Optimization Solver:** `intlinprog` for solving MILP models.
- **Methodology:** Performance metrics are derived from the average of multiple simulation instances using different random seeds to ensure statistical robustness.





## 5. Results

> [!NOTE]
>
> We are delighted to have achieved a perfect score of 5/5. 

The report is as follows:  **[Project_Report.pdf](./Project_Report.pdf)**.