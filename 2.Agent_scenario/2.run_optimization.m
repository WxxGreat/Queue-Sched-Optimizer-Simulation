function [best_order, target_gpus] = run_optimization(vv)

    N = size(vv, 1);
    prob = optimproblem('ObjectiveSense', 'minimize');
    M = 10000; 

    C1 = optimvar('C1', N, 'LowerBound', 0);
    C2 = optimvar('C2', N, 'LowerBound', 0);
    C3 = optimvar('C3', N, 'LowerBound', 0); 
    x = optimvar('x', N, 'Type', 'integer', 'LowerBound', 0, 'UpperBound', 1); % 1为GPU1, 0为GPU2
    y = optimvar('y', N, N, 'Type', 'integer', 'LowerBound', 0, 'UpperBound', 1); % CPU1/GPU排序
    z = optimvar('z', N, N, 'Type', 'integer', 'LowerBound', 0, 'UpperBound', 1); % CPU2排序
    makespan = optimvar('makespan', 'LowerBound', 0);

    prob.Objective = makespan;

% Constraint Logic
for j = 1:N
    % line constraints
    prob.Constraints.(['flow1_', num2str(j)]) = C1(j) >= vv(j,1);
    
    % GPU Path Selection
    prob.Constraints.(['gpu_pathA_', num2str(j)]) = C2(j) >= C1(j) + vv(j,2) - M*(1-x(j)); 
    prob.Constraints.(['gpu_pathB_', num2str(j)]) = C2(j) >= C1(j) + vv(j,3) - M*x(j);
    
    prob.Constraints.(['flow3_', num2str(j)]) = C3(j) >= C2(j) + vv(j,4);
    
    % Goal：Minimize Maximum Completion Time
    prob.Constraints.(['ms_', num2str(j)]) = makespan >= C3(j);

    for i = 1:N
        if i > j
            % CPU1, GPU, CPU2 Queuing constraints
            prob.Constraints.(['cpu1_seq1_', num2str(i),'_',num2str(j)]) = C1(i) - vv(i,1) >= C1(j) - M*y(i,j);
            prob.Constraints.(['cpu1_seq2_', num2str(i),'_',num2str(j)]) = C1(j) - vv(j,1) >= C1(i) - M*(1-y(i,j));
            
            % GPU1 constraints
            prob.Constraints.(['gpu1_seq1_', num2str(i),'_',num2str(j)]) = C2(i) - vv(i,2) >= C2(j) - M*y(i,j) - M*(1-x(i)) - M*(1-x(j));
            prob.Constraints.(['gpu1_seq2_', num2str(i),'_',num2str(j)]) = C2(j) - vv(j,2) >= C2(i) - M*(1-y(i,j)) - M*(1-x(i)) - M*(1-x(j));
            
            % GPU2 constraints
            prob.Constraints.(['gpu2_seq1_', num2str(i),'_',num2str(j)]) = C2(i) - vv(i,3) >= C2(j) - M*y(i,j) - M*x(i) - M*x(j);
            prob.Constraints.(['gpu2_seq2_', num2str(i),'_',num2str(j)]) = C2(j) - vv(j,3) >= C2(i) - M*(1-y(i,j)) - M*x(i) - M*x(j);

            % CPU2 constraints
            prob.Constraints.(['cpu2_seq1_', num2str(i),'_',num2str(j)]) = C3(i) - vv(i,4) >= C3(j) - M*z(i,j);
            prob.Constraints.(['cpu2_seq2_', num2str(i),'_',num2str(j)]) = C3(j) - vv(j,4) >= C3(i) - M*(1-z(i,j));

            % 6. Sequence Consistency Constraint
            prob.Constraints.(['consist1_', num2str(i),'_',num2str(j)]) = C2(i) <= C2(j) + M*(1 - z(i,j));
            prob.Constraints.(['consist2_', num2str(i),'_',num2str(j)]) = C2(j) <= C2(i) + M*z(i,j);
        end
    end
end

    opts = optimoptions('intlinprog', 'MaxTime', 80, 'Display', 'off');
    sol = solve(prob, 'Options', opts);

    % Outputs
    sol_x = round(double(sol.x));
    
    target_gpus = 2 - sol_x; % 修正映射：x=1 -> GPU1 (Port 1), x=0 -> GPU2 (Port 2)

    [~, sort_idx] = sort(double(sol.C1));
    best_order = zeros(N, 1);
    for p = 1:N 
        best_order(sort_idx(p)) = p; 
    end
end