% Import the model
model;

VERTICES = [
%   a0    a1  eps1 d1   eps2 d2
    0     0   3    10   0   12;
    0     0   3    10   0   10;
    0     0   3    12   0   10;
    0     0   3    12  0   12;
]';

STEPS = 100;
t = 0;

% Store initial vertices for plotting
initial_vertices = VERTICES;

for i = 1:STEPS
    VERTICES = C*VERTICES + b;
    t = t + T;
end

% Plot both configurations on the same figure
figure(1);
hold on;

% Get convex hulls
initial_points = [initial_vertices(4,:); initial_vertices(6,:)]';
final_points = [VERTICES(4,:); VERTICES(6,:)]';
k_initial = convhull(initial_points(:,1), initial_points(:,2));
k_final = convhull(final_points(:,1), final_points(:,2));

% Plot convex hulls
fill(initial_points(k_initial,1), initial_points(k_initial,2), 'b', 'FaceAlpha', 0.1, 'EdgeColor', 'b', 'DisplayName', 'Initial Hull');
fill(final_points(k_final,1), final_points(k_final,2), 'r', 'FaceAlpha', 0.1, 'EdgeColor', 'r', 'DisplayName', 'Final Hull');

% Plot points
plot(initial_vertices(4,:), initial_vertices(6,:), 'bo', 'MarkerFaceColor', 'b', 'DisplayName', 'Initial Points');
plot(VERTICES(4,:), VERTICES(6,:), 'rx', 'LineWidth', 2, 'DisplayName', 'Final Points');

title('Initial and Final Configurations with Convex Hulls');
xlabel('d_1');
ylabel('d_2');
grid on;
legend('show');
hold off;

disp(VERTICES);
