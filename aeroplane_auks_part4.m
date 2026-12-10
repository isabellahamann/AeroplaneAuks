% Task 4: High-Quality Bifurcation Comparison Plot with Streamlines
clear; clc; close all;

% Grid for vector field (less dense to avoid clutter)
theta_vec = linspace(-pi, 2*pi, 35); 
s_vec = linspace(0.1, 2.5, 20);
[Theta, S] = meshgrid(theta_vec, s_vec);

% Calculate vector field
D_values = [0, 0.5]; 

% Make the figure window wider for high resolution
figure('Name', 'Bifurcation Analysis', 'Color', 'w', 'Position', [100 100 1200 500]);

for i = 1:length(D_values)
    D = D_values(i);
    subplot(1, 2, i);
    hold on; grid on; box on; 

    % 1. Plot Vector Field (Streamlines look much cleaner than quiver)
    dTheta = (S.^2 - cos(Theta)) ./ S;
    dS = -sin(Theta) - D * S.^2;

    % Normalize arrows and scale them to a fixed length for uniformity
    L = sqrt(dTheta.^2 + dS.^2) + 1e-6;
    dT_norm = dTheta ./ L;
    dS_norm = dS ./ L;

    % Plot subtle, uniform arrows
    quiver(Theta, S, dT_norm, dS_norm, 0.6, 'Color', [0.7 0.7 0.7], 'LineWidth', 1);

    % 2. Plot Equilibrium point
    theta_eq = atan(-D);
    s_eq = (1 + D^2)^(-1/4);
    plot(theta_eq, s_eq, 'ro', 'MarkerSize', 10, 'MarkerFaceColor', 'r', 'LineWidth', 1.5);

    % 3. Plot Trajectories (Thick lines for contrast)
    tspan = [0, 80]; 
    % Choose initial conditions that show the flow well
    s0_values = [0.3, 2.0]; 
    colors = {'b', 'm'}; % Blue and Magenta

    for j = 1:length(s0_values)
        s0 = s0_values(j);
        [t, y] = ode45(@(t,y) [(y(2)^2 - cos(y(1)))/max(y(2),1e-6); -sin(y(1)) - D*y(2)^2], ...
            tspan, [0, s0]);
        plot(y(:,1), y(:,2), 'Color', colors{j}, 'LineWidth', 2.5); 
    end

    % Formatting
    xlim([-pi, 2*pi]); ylim([0, 2.5]);
    xticks([-pi, 0, pi, 2*pi]);
    xticklabels({'-\pi', '0', '\pi', '2\pi'});
    xlabel('\theta (Angle)', 'FontSize', 12, 'FontWeight', 'bold'); 
    ylabel('s (Scaled Speed)', 'FontSize', 12, 'FontWeight', 'bold');
    title(['Phase Portrait for D = ', num2str(D)], 'FontSize', 14);
    set(gca, 'FontSize', 11);
end