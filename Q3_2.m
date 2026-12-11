D_val = 0:0.1:0.5;
s_min = zeros(size(D_val));
tspan = linspace(0,80,8001);
options = odeset('RelTol', 1e-10, 'AbsTol', 1e-12);

for i = 1:length(D_val)
    D=D_val(i);
    f = @(t,u) [u(2)^2 - cos(u(1)); -u(2)*sin(u(1))-D*u(2)^3];
    a = 1;
    b = 30;

    for j = 1:25
        m = (a+b)/2;
        U0 = [0;m];
        [~,u] = ode45(f,tspan,U0,options);
        F = max(u(:,1)) - 2*pi;
        if F < 0
            a = m;
        else
            b = m;
        end
    end
    s_min(i) = (a+b)/2;

end

figure;
plot(D_val,s_min,'o-')
xlabel('D');
ylabel('s');
