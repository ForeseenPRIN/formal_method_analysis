% Run the model script
model;

% example of execution
%x = [0, 0, 10, 10, 5, 0, 0, 10, 5]';
x = build_x(0, -5, -10, 10, 0, 0);
t = 0;

for i = 1:3000
    if mod(t, 0.5) < 1e-6 
        fprintf('At t = %.1f\ts: d1 = %.4f, d2 = %.4f,\ta1 = %.4f, a2 = %.4f\n', t, x(4), x(6), x(2), x(4));
    end

    x = C*x + b;
    
    t = t + T;
end
