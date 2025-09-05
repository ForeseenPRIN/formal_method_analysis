% Import the model
model;

% Threasholds for mode 1
ACC = [
    -0.5 -0.022198461144605303
    -0.022198461144605303 0.00326546462243685
    0.00326546462243685 1.496199855155338
    1.496199855155338 3.4146423435309905
    3.4146423435309905 4
    ];

VEL = [
    0   0.16718367909731416
    0.16718367909731416 5.751264263743772
    5.751264263743772 16.066610403748996
    16.066610403748996 16.103527320514445
    16.103527320514445 16.5
    ];

DIST = [
    4 12
    12 13.5
    13.5 14.5
    14.5 16.0
    16 20
    ];

%x0 = [0 0.0168449070013599	0.0223170444717553	13.87653513667	0.0377204912808189	13.7347189130619];
%x1 = [0 0.0180145881078211	0.00430801166078609	13.9764373384762	0.0101037093395036	13.9403050819676];
%x1 = [0 -0.0110145881078211	0.00430801166078609	14.2764373384762	0.0101037093395036	14.1403050819676];

x0 = [0 2.35648381093623	0.79529918836782	7.80372747319234	0.60725872600206	6.63091230091191];
x1 = [0 2.94756281298862	0.797811560022601	8.60903352490417	0.626461059177459	7.24499713629291];

%v_leader = 16.1464758671554;
v_leader = 14.89;


%t0 = 34; t1 = 40;
t0 = 5; t1 = 6;
STEPS = floor((t1-t0)/T);

% Lambda function to create polyhedron
create_polyhedron = @(x, v0) create_polyhedron_function(x, v0, ACC, VEL, DIST);

% Create polyhedra for x0 and x1
P0 = create_polyhedron(x0, v_leader);
P1 = create_polyhedron(x1, v_leader);

% Local function to create polyhedron
function P = create_polyhedron_function(x, v0, ACC, VEL, DIST)
    a1 = x(2);
    eps1 = x(3);
    d1 = x(4);
    eps2 = x(5);
    d2 = x(6);

    v1 = v0 - eps1;
    v2 = v0 - eps1 - eps2;

    a1_idx = find(ACC(:,1) <= a1 & a1 <= ACC(:,2));
    if isempty(a1_idx)
        error('a1 not in any ACC interval');
    end
    a1_bounds = ACC(a1_idx, :);

    v1_idx = find(VEL(:,1) <= v1 & v1 <= VEL(:,2));
    if isempty(v1_idx)
        error('v1 not in any VEL interval');
    end
    v1_bounds = VEL(v1_idx, :);
    eps1_bounds = [v0 - v1_bounds(2), v0 - v1_bounds(1)];

    d1_idx = find(DIST(:,1) <= d1 & d1 <= DIST(:,2));
    if isempty(d1_idx)
        error('d1 not in any DIST interval');
    end
    d1_bounds = DIST(d1_idx, :);

    v2_idx = find(VEL(:,1) <= v2 & v2 <= VEL(:,2));
    if isempty(v2_idx)
        error('v2 not in any VEL interval');
    end
    v2_bounds = VEL(v2_idx, :);
    eps2_bounds = [v1_bounds(1) - v2_bounds(2), v1_bounds(2) - v2_bounds(1)];

    d2_idx = find(DIST(:,1) <= d2 & d2 <= DIST(:,2));
    if isempty(d2_idx)
        error('d2 not in any DIST interval');
    end
    d2_bounds = DIST(d2_idx, :);

    %lb = [0, a1_bounds(1), eps1_bounds(1), d1_bounds(1), eps2_bounds(1), d2_bounds(1)];
    %ub = [0, a1_bounds(2), eps1_bounds(2), d1_bounds(2), eps2_bounds(2), d2_bounds(2)];

    P = [
        a1_bounds(1)   eps1_bounds(1)   d1_bounds(1)   eps2_bounds(1)   d2_bounds(1);
        a1_bounds(1)   eps1_bounds(1)   d1_bounds(1)   eps2_bounds(1)   d2_bounds(2);
        a1_bounds(1)   eps1_bounds(1)   d1_bounds(1)   eps2_bounds(2)  d2_bounds(1);
        a1_bounds(1)   eps1_bounds(1)   d1_bounds(1)   eps2_bounds(2)  d2_bounds(2);
        a1_bounds(1)   eps1_bounds(1)   d1_bounds(2)  eps2_bounds(1)   d2_bounds(1);
        a1_bounds(1)   eps1_bounds(1)   d1_bounds(2)  eps2_bounds(1)   d2_bounds(2);
        a1_bounds(1)   eps1_bounds(1)   d1_bounds(2)  eps2_bounds(2)  d2_bounds(1);
        a1_bounds(1)   eps1_bounds(1)   d1_bounds(2)  eps2_bounds(2)  d2_bounds(2);
        a1_bounds(1)   eps1_bounds(2)  d1_bounds(1)   eps2_bounds(1)   d2_bounds(1);
        a1_bounds(1)   eps1_bounds(2)  d1_bounds(1)   eps2_bounds(1)   d2_bounds(2);
        a1_bounds(1)   eps1_bounds(2)  d1_bounds(1)   eps2_bounds(2)  d2_bounds(1);
        a1_bounds(1)   eps1_bounds(2)  d1_bounds(1)   eps2_bounds(2)  d2_bounds(2);
        a1_bounds(1)   eps1_bounds(2)  d1_bounds(2)  eps2_bounds(1)   d2_bounds(1);
        a1_bounds(1)   eps1_bounds(2)  d1_bounds(2)  eps2_bounds(1)   d2_bounds(2);
        a1_bounds(1)   eps1_bounds(2)  d1_bounds(2)  eps2_bounds(2)  d2_bounds(1);
        a1_bounds(1)   eps1_bounds(2)  d1_bounds(2)  eps2_bounds(2)  d2_bounds(2);
        a1_bounds(2)   eps1_bounds(1)   d1_bounds(1)   eps2_bounds(1)   d2_bounds(1);
        a1_bounds(2)   eps1_bounds(1)   d1_bounds(1)   eps2_bounds(1)   d2_bounds(2);
        a1_bounds(2)   eps1_bounds(1)   d1_bounds(1)   eps2_bounds(2)  d2_bounds(1);
        a1_bounds(2)   eps1_bounds(1)   d1_bounds(1)   eps2_bounds(2)  d2_bounds(2);
        a1_bounds(2)   eps1_bounds(1)   d1_bounds(2)  eps2_bounds(1)   d2_bounds(1);
        a1_bounds(2)   eps1_bounds(1)   d1_bounds(2)  eps2_bounds(1)   d2_bounds(2);
        a1_bounds(2)   eps1_bounds(1)   d1_bounds(2)  eps2_bounds(2)  d2_bounds(1);
        a1_bounds(2)   eps1_bounds(1)   d1_bounds(2)  eps2_bounds(2)  d2_bounds(2);
        a1_bounds(2)   eps1_bounds(2)  d1_bounds(1)   eps2_bounds(1)   d2_bounds(1);
        a1_bounds(2)   eps1_bounds(2)  d1_bounds(1)   eps2_bounds(1)   d2_bounds(2);
        a1_bounds(2)   eps1_bounds(2)  d1_bounds(1)   eps2_bounds(2)  d2_bounds(1);
        a1_bounds(2)   eps1_bounds(2)  d1_bounds(1)   eps2_bounds(2)  d2_bounds(2);
        a1_bounds(2)   eps1_bounds(2)  d1_bounds(2)  eps2_bounds(1)   d2_bounds(1);
        a1_bounds(2)   eps1_bounds(2)  d1_bounds(2)  eps2_bounds(1)   d2_bounds(2);
        a1_bounds(2)   eps1_bounds(2)  d1_bounds(2)  eps2_bounds(2)  d2_bounds(1);
        a1_bounds(2)   eps1_bounds(2)  d1_bounds(2)  eps2_bounds(2)  d2_bounds(2);
        ];
end

% DO THE ITERATIVE METHOD
R1 = P0;
R1 = [-0.001*ones(size(R1, 1), 1), R1; 0.001*ones(size(R1, 1), 1), R1]';

for i = 1:STEPS
    R1 = C*R1 + b;
end

R1 = R1';
R1 = R1(:, 2:end);
R1 = R1(1:32, :);

% COMPUTE THE HYPER-VOLUMES

TOL = 1e-15; % Tolerance for numerical comparisons

% Convert polyhedron A to H-representation
[A1, b1, Aeq1, beq1] = vert2lcon(R1, TOL);

% Convert polyhedron B to H-representation
[A2, b2, Aeq2, beq2] = vert2lcon(P1, TOL);

% Combine constraints for intersection
A_intersection = [A1; A2];
b_intersection = [b1; b2];
Aeq_intersection = [Aeq1; Aeq2];
beq_intersection = [beq1; beq2];

% Compute vertices of the intersection
Z1 = lcon2vert(A_intersection, b_intersection, Aeq_intersection, beq_intersection, TOL);

if isempty(Z1)
    volZ = 0; % Empty intersection
else
    try
        % Compute convex hull and hypervolume
        [~, volZ] = convhulln(Z1, ["QJ"]);
    catch
        volZ = 0; % Degenerate or error case
    end
end

U1 = [R1;P1];

[~, volP0] = convhulln(P0, ["QJ"]);
[~, volR1] = convhulln(R1, ["QJ"]);
[~, volP1] = convhulln(P1, ["QJ"]);
[~, volU1] = convhulln(U1, ["QJ"]);

% REMOVE DISTANCES
P0_3D = P0; P0_3D(:,5) = []; P0_3D(:,3) = [];
R1_3D = R1; R1_3D(:,5) = []; R1_3D(:,3) = [];
P1_3D = P1; P1_3D(:,5) = []; P1_3D(:,3) = [];
Z1_3D = Z1; Z1_3D(:,5) = []; Z1_3D(:,3) = [];
U1_3D = U1; U1_3D(:,5) = []; U1_3D(:,3) = [];

% REMOVE EVERTHING BUT DISTANCES
P0_2D = P0; P0_2D(:,4) = []; P0_2D(:,2) = []; P0_2D(:,1) = [];
R1_2D = R1; R1_2D(:,4) = []; R1_2D(:,2) = []; R1_2D(:,1) = [];
P1_2D = P1; P1_2D(:,4) = []; P1_2D(:,2) = []; P1_2D(:,1) = [];
Z1_2D = Z1; Z1_2D(:,4) = []; Z1_2D(:,2) = []; Z1_2D(:,1) = [];
U1_2D = U1; U1_2D(:,4) = []; U1_2D(:,2) = []; U1_2D(:,1) = [];

% volumes
[~, volP0_3D] = convhulln(P0_3D, ["QJ"]);
[~, volR1_3D] = convhulln(R1_3D, ["QJ"]);
[~, volP1_3D] = convhulln(P1_3D, ["QJ"]);
[~, volZ1_3D] = convhulln(Z1_3D, ["QJ"]);
[~, volU1_3D] = convhulln(U1_3D, ["QJ"]);
[~, volP0_2D] = convhulln(P0_2D, ["QJ"]);
[~, volR1_2D] = convhulln(R1_2D, ["QJ"]);
[~, volP1_2D] = convhulln(P1_2D, ["QJ"]);
[~, volU1_2D] = convhulln(U1_2D, ["QJ"]);
[~, volZ1_2D] = convhulln(Z1_2D, ["QJ"]);


fprintf("Volume,5D,3D,2D\n")
fprintf("P0,%d,%d,%d\n",      volP0,        volP0_3D,           volP0_2D);
fprintf("R1,%d,%d,%d\n",      volR1,        volR1_3D,           volR1_2D);
fprintf("P1,%d,%d,%d\n",      volP1,        volP1_3D,           volP1_2D);
fprintf("Z1,%d,%d,%d\n",      volZ,         volZ1_3D,            volZ1_2D);
fprintf("U1,%d,%d,%d\n",      volU1,        volU1_3D,           volU1_2D);
fprintf("R1-Z1,%d,%d,%d\n",   volR1 - volZ, volR1_3D - volZ1_3D, volR1_2D - volZ1_2D);
fprintf("P1-Z1,%d,%d,%d\n",   volP1 - volZ, volP1_3D - volZ1_3D, volP1_3D - volZ1_3D);


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Plot both configurations on the same figure
figure(1);
clf();
hold on;

% Get convex hulls
k_initial = convhull(P0_2D);
k_final = convhull(R1_2D);

% Plot convex hulls
fill(P0_2D(k_initial,1), P0_2D(k_initial,2), 'b', 'FaceAlpha', 0.1, 'EdgeColor', 'b', 'DisplayName', 'P0');
fill(R1_2D(k_final,1), R1_2D(k_final,2), 'r', 'FaceAlpha', 0.1, 'EdgeColor', 'r', 'DisplayName', 'R1');
fill(P1_2D(k_final,1), P1_2D(k_final,2), 'g', 'FaceAlpha', 0.1, 'EdgeColor', 'g', 'DisplayName', 'P1');

% Plot points
plot(P0_2D(:,1), P0_2D(:,2), 'bo', 'MarkerFaceColor', 'b', 'DisplayName', 'v P0');
plot(R1_2D(:,1), R1_2D(:,2), 'rx', 'LineWidth', 2, 'DisplayName', 'v R1');
plot(P1_2D(:,1), P1_2D(:,2), 'gv', 'LineWidth', 2, 'DisplayName', 'v P1');


xlabel('d_1');
ylabel('d_2');
grid on;
legend('show');
hold off;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Plot both configurations on the same figure
figure(2);
clf();
hold on;

% Get convex hulls for 3D points
[k_initial, ~] = convhull(P0_3D);
[k_final, ~] = convhull(R1_3D);
[k_p1, ~] = convhull(P1_3D);

% Plot convex hulls using trisurf
trisurf(k_initial, P0_3D(:,1), P0_3D(:,2), P0_3D(:,3), ...
    'FaceColor', 'b', 'FaceAlpha', 0.1, 'EdgeColor', 'b', 'DisplayName', 'P0');
trisurf(k_final, R1_3D(:,1), R1_3D(:,2), R1_3D(:,3), ...
    'FaceColor', 'r', 'FaceAlpha', 0.1, 'EdgeColor', 'r', 'DisplayName', 'R1');
trisurf(k_p1, P1_3D(:,1), P1_3D(:,2), P1_3D(:,3), ...
    'FaceColor', 'g', 'FaceAlpha', 0.1, 'EdgeColor', 'g', 'DisplayName', 'P1');

% Plot 3D points
scatter3(P0_3D(:,1), P0_3D(:,2), P0_3D(:,3), ...
    'bo', 'filled', 'DisplayName', 'v P0');
scatter3(R1_3D(:,1), R1_3D(:,2), R1_3D(:,3), ...
    'rx', 'LineWidth', 2, 'DisplayName', 'v R1');
scatter3(P1_3D(:,1), P1_3D(:,2), P1_3D(:,3), ...
    'gv', 'LineWidth', 2, 'DisplayName', 'v P1');

xlabel('a_1');
ylabel('ε_1');
zlabel('ε_2'); % Add z-axis label for 3D
grid on;
legend('show');
hold off;
