% Import the model
model;

VERTICES = [
    0     0   3    10    0   5;
    0.2   0   6    10    0   5;
    0.1   0   6    -4    0   5;
    0     0   6    15    0   5;
    0     0   3    -4    4   8;
    0     3   5.5  12   -2  10;
    0    -2   3    10    4   5;
    0.5  -2   2    10    4   7.5;
   -0.24 -2   9    10    4   2;
   0.11  2    0    20    0   14
]';

STEPS = 3000;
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
plot(VERTICES(4,:), VERTICES(6,:), 'rx', 'LineWidth', 2, 'DisplayName', ['Final (t = ' sprintf('%.2f', t) ' s)']);

title('Initial and Final Configurations with Convex Hulls');
xlabel('d_1');
ylabel('d_2');
grid on;
legend('show');
hold off;

% Set display format to 2 decimal places
format('%.2f');
disp('Final vertices:');
disp(VERTICES);
