% Import the model
model;

% Define constraints matrix A and vector d for Ax <= d

n = 7;  % dimension of x
A = zeros(14, n);  % 14 = 7 variables * 2 inequalities each
d = zeros(14, 1);

% Representing x = [0, 0, 10, 5, 0, 0, 5]'

% x1 = 0
A(1,1) = 1;   % x1 ≤ 0
A(2,1) = -1;  % -x1 ≤ 0
d(1:2) = [0; 0];

% x2 = 0
A(3,2) = 1;   % x2 ≤ 0
A(4,2) = -1;  % -x2 ≤ 0
d(3:4) = [0; 0];

% x3 = 10
A(5,3) = 1;   % x3 ≤ 10
A(6,3) = -1;  % -x3 ≤ -10
d(5:6) = [10; -10];

% x4 = 5
A(7,4) = 1;   % x4 ≤ 5
A(8,4) = -1;  % -x4 ≤ -5
d(7:8) = [5; -5];

% x5 = 0
A(9,5) = 1;   % x5 ≤ 0
A(10,5) = -1; % -x5 ≤ 0
d(9:10) = [0; 0];

% x6 = 0
A(11,6) = 1;  % x6 ≤ 0
A(12,6) = -1; % -x6 ≤ 0
d(11:12) = [0; 0];

% x7 = 5
A(13,7) = 1;  % x7 ≤ 5
A(14,7) = -1; % -x7 ≤ -5
d(13:14) = [5; -5];

tolatex(A,d)

% The polyhedron is defined by Ax <= d

STEPS = 200;
t = 0;


%A = A*C^(-STEPS);


CI = inv(C);

for i = 1:STEPS
    % Update the polyhedron
    A = A/C;
    %d = d + A*(C\b);
    d = d + (A/C)*b;

    % poorman's numerical stability
    %A(abs(A) < 1) = 0;
    %d(abs(d) < 1) = 0;

    % Normalize to prevent numerical issues
    %[A, d] = normalize_polyhedron(A, d);
    
    % Check if polyhedron becomes unbounded
    %[is_unbounded, direction] = is_polyhedron_unbounded(A);
    % if is_unbounded
    %     fprintf('Polyhedron became unbounded at step %d\n', i);
    %     fprintf('Recession direction found:\n');
    %     disp(direction);
    %     break;
    % end
    
    t = t + T;
    
    % Optional: print the maximum coefficient magnitude to monitor stability
    if mod(i, 50) < 1e-16
        fprintf('Step %d - Max |A|: %.2e, Max |d|: %.2e\n', i, max(abs(A(:))), max(abs(d)));
    end
end


[is_unbounded, direction] = is_polyhedron_unbounded(A);
if is_unbounded
    fprintf('Polyhedron became unbounded at step %d\n', i);
    fprintf('Recession direction found:\n');
    disp(direction);
end

tolatex(A,d)
