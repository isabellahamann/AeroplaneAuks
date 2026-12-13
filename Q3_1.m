theta = linspace(-pi,pi, 1000);
s = linspace(0,2.5,1000);

[Theta,S] = meshgrid(theta,s);

H = S.^3/3 - S .* cos(Theta);
C2 = [-0.66, -0.5, -0.25, 0, 0.25, 0.5, 1];

figure;
hold on;
[C,h] = contour(Theta, S, H, C2);
clabel(C,h,FontSize=15);

contour(Theta, S, H, [0,0], 'r', 'LineWidth',2);
plot(0,1,'ko', 'MarkerFaceColor','k');
xlabel('$\theta$', Interpreter='latex');
ylabel('s');
xticks([-pi,-pi/2,0,pi/2,pi]);
TickLabelInterpretr = 'latex';
xticklabels({'-\pi','-\pi/2', '0', '\pi/2','\pi'})

xlim([-pi pi]);
ylim([0 2.5])
