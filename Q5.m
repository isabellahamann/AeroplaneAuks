D = 0.2;
U0 = [0;1.2];
T=5;

f= @(t,u) [u(2)^2 - cos(u(1)); -u(2)*sin(u(1)) - D*u(2)^3];

options = odeset('RelTol',1e-10, 'AbsTol',1e-12);
[~,uRef] = ode45(f,[0 T],U0,options);
exactVal = uRef(end,:)';

hVal = [0.2 0.1 0.05 0.025 0.0125];
errors = zeros(size(hVal));

for i = 1:length(hVal)
    
    h = hVal(i);
    N = round(T/h);
    u = U0;

    for n=1:N
        k1 = f(0,u);
        k2 = f(0,u+h*k1/2);
        u = u+h*k2;
    end

    errors(i) = norm(u-exactVal,2);

end

p= zeros(1,length(hVal)-1);
for i = 1:length(hVal)-1;
    p(i) = log(errors(i)/errors(i+1))/log(2);
end
disp(p)
figure;
loglog(hVal, errors, 'o-');
hold on;
loglog(hVal, hVal.^2, '--');

xlabel("Step size");
ylabel("Errors");
legend('RK2', 'O(h^2)', 'FontSize', 20);
