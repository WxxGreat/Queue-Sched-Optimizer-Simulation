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

% Queue capacities
KG = 100;           % GPU queue capacity
KC = 3;          % CPU2 queue capacity