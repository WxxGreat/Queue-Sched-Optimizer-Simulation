clear all
clc
% Service rates (per minute)
muC1 = 8;         % CPU1 service rate
muC2 = 8;         % CPU2 service rate
muG  = 5;         % GPU service rate (GPU1 and GPU2)

% Queue capacities
KG = inf;         % GPU queue capacity
KC = inf;         % CPU2 queue capacity

%% Agent 1
% sim_times = 10;
% max_latency = zeros(1, sim_times);
% for sim_times = 1:sim_times
% out = sim('Agent1');
% max_latency(sim_times) = max(out.simend.Time);
% sim_times
% end
% avg_completion_time = mean(max_latency)

sim_counts = 200; 
in(1:sim_counts) = Simulink.SimulationInput('Agent1');
for i = 1:sim_counts
    in(i) = in(i).setModelParameter('FastRestart', 'on');
end
out = parsim(in, 'TransferBaseWorkspaceVariables', 'on');


max_latency = zeros(1, sim_counts);
for i = 1:sim_counts
    max_latency(i) = max(out(i).simend.Time) - min(out(i).simstart.Time);
end

avg_completion_time = mean(max_latency);
fprintf('Avg finish time of %d times simulations: %f\n', sim_counts, avg_completion_time);

plot(max_latency,'o-');
hold on
plot([0,sim_counts],[avg_completion_time,avg_completion_time],'r--', 'LineWidth', 2);
legend('Max Latency per Run', 'Average Completion Time', 'Location', 'best');
ylabel('Time (seconds)');      
title('Agent Scenario: Optimization Results');
grid on;

%% Agent 2

N = 7;

sim_counts = 200; 
in(1:sim_counts) = Simulink.SimulationInput('Agent2');
for i = 1:sim_counts
    in(i) = in(i).setModelParameter('FastRestart', 'on');
end
out = parsim(in, 'TransferBaseWorkspaceVariables', 'on');


max_latency = zeros(1, sim_counts);
for i = 1:sim_counts
    max_latency(i) = max(out(i).simend.Time) - min(out(i).simstart.Time);
end

avg_completion_time = mean(max_latency);

fprintf('Avg finish time of %d times simulations: %f\n', sim_counts, avg_completion_time);

plot(max_latency,'o-');
hold on
plot([0,sim_counts],[avg_completion_time,avg_completion_time],'r--', 'LineWidth', 2);
legend('Max Latency per Run', 'Average Completion Time', 'Location', 'best');
ylabel('Time (seconds)');      
title('Agent Scenario: Optimization Results');
grid on;