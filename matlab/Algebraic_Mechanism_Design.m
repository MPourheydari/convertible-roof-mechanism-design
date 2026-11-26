%% Clear Workspace
clear;
clc;

%% Known Link Lengths
a1 =700 ;
a4 = 227.3;

%% Link Length Limits
a2_min = 180;
a2_max =250 ;

a3_min =600 ;
a3_max = 700;

%% Input Parameters
Delta_phi = input('Delta_phi = ');
Delta_psi = input('Delta_psi = ');

phi1_min = input('phi1 minimum = ');
phi1_max = input('phi1 maximum = ');

psi1_min = input('psi1 minimum = ');
psi1_max = input('psi1 maximum = ');

%% Search Step
x =0.2 ;

%% Maximum Allowed Initial Angle Difference
max_diff = abs(Delta_phi - Delta_psi);

%% Initialize Solutions
solutions = [];
solution_count = 0;

%% Calculate K2
K2 = a4 / a1;

%% Search Over phi1 and psi1
for phi1 = phi1_min:x:phi1_max

    for psi1 = psi1_min:x:psi1_max

        %% Initial Angle Difference Condition
        if abs(phi1 - psi1) > max_diff
            continue;
        end

        %% Calculate phi3 and psi3
        phi3 = phi1 + 0.863 * Delta_phi;
        psi3 = psi1 + 0.863 * Delta_psi;

        %% Calculate Omegas
        omega1 = cosd(phi1);
        omega2 = cosd(phi3);

        omega3 = cosd(phi1 - psi1) + K2*cosd(psi1);
        omega4 = cosd(phi3 - psi3) + K2*cosd(psi3);

        %% Check Denominator
        denominator = omega1 - omega2;

        if abs(denominator) < 1e-12
            continue;
        end

        %% Calculate K1 and K3
        K1 = (omega3 - omega4) / denominator;

        K3 = (omega1*omega4 - omega2*omega3) ...
             / denominator;

        %% Calculate a3
        if abs(K1) < 1e-12
            continue;
        end

        a3 = a4 / K1;

        %% Calculate a2
        a2_squared = a1^2 + a3^2 + a4^2 ...
                     - 2*a1*a3*K3;

        if a2_squared < 0
            continue;
        end

        a2 = sqrt(a2_squared);

        %% Apply Link Length Constraints
        if a2 < a2_min || a2 > a2_max
            continue;
        end

        if a3 < a3_min || a3 > a3_max
            continue;
        end

        %% Store Valid Solution
        solution_count = solution_count + 1;

        solutions(solution_count,:) = ...
            [phi1, psi1, a1, a2, a3, a4];

    end
end

%% Display Number of Solutions
fprintf('\n=====================================\n');
fprintf('Number of valid solutions = %d\n', solution_count);
fprintf('=====================================\n');

%% Display Solutions
for i = 1:solution_count

    fprintf('\nSolution %d:\n', i);

    fprintf('phi1 = %.4f deg\n', solutions(i,1));
    fprintf('psi1 = %.4f deg\n', solutions(i,2));

    fprintf('a1 = %.8f\n', solutions(i,3));
    fprintf('a2 = %.8f\n', solutions(i,4));
    fprintf('a3 = %.8f\n', solutions(i,5));
    fprintf('a4 = %.8f\n', solutions(i,6));

end

%% Figure 4: Candidate design-space plot
% Append this section after the existing search code has populated `solutions`.
% The solutions matrix columns are:
% [phi1, psi1, a1, a2, a3, a4].

if isempty(solutions)
    warning('No candidate solutions are available to plot.');
else
    figure('Color','w','Position',[100 100 1200 650]);
    hold on;
    grid on;
    box on;

    % All algebraically admissible candidates: a2 on x-axis, a3 on y-axis.
    hAll = scatter(solutions(:,4), solutions(:,5), 28, 'o', ...
        'MarkerEdgeColor',[0.30 0.58 0.76], ...
        'MarkerFaceColor','none', 'LineWidth',1.1);

    % Highlight selected rows from the displayed candidate set.
    idx1   = 1;
    idx559 = 559;
    idx534 = 534;
    idx123 = 123;
    idx329 = 329;

    % Guard the highlighted indices in case the search returns fewer rows.
    nSol = size(solutions,1);
    requiredIdx = [idx1 idx559 idx534 idx123 idx329];
    if any(requiredIdx > nSol)
        error('The current solutions array does not contain all five highlighted indices.');
    end

    h1 = scatter(solutions(idx1,4), solutions(idx1,5), 105, 'o', ...
        'MarkerFaceColor',[1.00 0.50 0.05], 'MarkerEdgeColor','k', 'LineWidth',1.0);
    h559 = scatter(solutions(idx559,4), solutions(idx559,5), 105, 'o', ...
        'MarkerFaceColor',[0.20 0.65 0.22], 'MarkerEdgeColor','k', 'LineWidth',1.0);
    h534 = scatter(solutions(idx534,4), solutions(idx534,5), 190, '*', ...
        'MarkerEdgeColor',[0.90 0.10 0.10], 'LineWidth',2.0);
    h123 = scatter(solutions(idx123,4), solutions(idx123,5), 105, 'o', ...
        'MarkerFaceColor',[0.60 0.35 0.70], 'MarkerEdgeColor','k', 'LineWidth',1.0);
    h329 = scatter(solutions(idx329,4), solutions(idx329,5), 105, 'o', ...
        'MarkerFaceColor',[0.55 0.32 0.25], 'MarkerEdgeColor','k', 'LineWidth',1.0);

    % Point labels.
    text(solutions(idx1,4)+0.10,   solutions(idx1,5)+0.20,   '#1',   'FontSize',11);
    text(solutions(idx559,4)+0.10, solutions(idx559,5)+0.30, '#559', 'FontSize',11);
    text(solutions(idx534,4)+0.10, solutions(idx534,5)-0.65, '#534', 'FontSize',11);
    text(solutions(idx123,4)+0.10, solutions(idx123,5)+0.25, '#123', 'FontSize',11);
    text(solutions(idx329,4)+0.10, solutions(idx329,5)+0.30, '#329', 'FontSize',11);

    xlabel('Coupler length, a_2 (mm)');
    ylabel('Output-link length, a_3 (mm)');
    title(sprintf('Candidate design space from the MATLAB search (%d candidates)', nSol));
    legend([hAll h1 h559 h534 h123 h329], ...
        {'All algebraically admissible candidates', ...
         'Solution #1', 'Solution #559', ...
         'Selected representative: #534', ...
         'Solution #123', 'Solution #329'}, ...
        'Location','southwest');
    set(gca,'FontName','Arial','FontSize',12,'LineWidth',1.0);
    hold off;

    exportgraphics(gcf,'algebraic_solution_family_five.png','Resolution',300);
end
