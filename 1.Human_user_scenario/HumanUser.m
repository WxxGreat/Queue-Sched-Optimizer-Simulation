clear all
clc

% ===== SLM Human scenario parameters =====

% Arrival rate (Poisson)
gamma_p = 5;      % prompts per minute

% Service rates (per minute)
muC1 = 8;         % CPU1 service rate
muC2 = 8;         % CPU2 service rate
muG  = 5;         % GPU service rate (GPU1 and GPU2)

% Acceptance probability
pA = 0.7;         % probability to exit after CPU2

%% (1) Queue capacities
KG = 18;          % GPU queue capacity
KC = 4;           % CPU2 queue capacity
sim("HumanUser_1.slx")

%% (2) choose smallest load
KG = 14;         % GPU queue capacity
KC = 3;          % CPU2 queue capacity
sim("HumanUser_2.slx")

%% (3) a single M/M/2/K queue
KG = 9;          % queue capacity
KC = 8;          % CPU2 queue capacity
sim("HumanUser_3.slx")