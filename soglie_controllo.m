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

% Each row of the matrices ACC, VEL, DIST represent a label for an interval of values of a_i, v_i and d_i respectivelly
% Consider the case with 1 leader with 0 acceleration and two follower cars, as defined in the model.m
% Perform the cartesian product of all possible combinations for the two followers and build, for each of them the
% appropriate polyhedron

% Initialize cell array to store polyhedra
polyhedra_init = zeros(6, 32, 5^6);
polyhedra = zeros(6, 32, 5^6);
i = 1;
% Iterate over all combinations for both cars
for a1_idx = 1:5
    for v0_idx = 1:5
        for v1_idx = 1:5
            for d1_idx = 1:5
                for v2_idx = 1:5
                    for d2_idx = 1:5
                        % get intervals for leader
                        v0_low = VEL(v0_idx, 1); v0_high = VEL(v0_idx, 2);

                        % Get intervals for car 1
                        a1_low = ACC(a1_idx, 1); a1_high = ACC(a1_idx, 2);
                        v1_low = VEL(v1_idx, 1); v1_high = VEL(v1_idx, 2);
                        d1_low = DIST(d1_idx, 1); d1_high = DIST(d1_idx, 2);

                        % Get intervals for car 2
                        v2_low = VEL(v2_idx, 1); v2_high = VEL(v2_idx, 2);
                        d2_low = DIST(d2_idx, 1); d2_high = DIST(d2_idx, 2);

                        eps1_low = v0_low - v1_high;
                        eps1_high = v0_high - v1_low;
                        eps2_low = v1_low - v2_high;
                        eps2_high = v1_high - v2_low;

                        VERTICES = [
                            0   a1_low   eps1_low   d1_low   eps2_low   d2_low;
                            0   a1_low   eps1_low   d1_low   eps2_low   d2_high;
                            0   a1_low   eps1_low   d1_low   eps2_high  d2_low;
                            0   a1_low   eps1_low   d1_low   eps2_high  d2_high;
                            0   a1_low   eps1_low   d1_high  eps2_low   d2_low;
                            0   a1_low   eps1_low   d1_high  eps2_low   d2_high;
                            0   a1_low   eps1_low   d1_high  eps2_high  d2_low;
                            0   a1_low   eps1_low   d1_high  eps2_high  d2_high;
                            0   a1_low   eps1_high  d1_low   eps2_low   d2_low;
                            0   a1_low   eps1_high  d1_low   eps2_low   d2_high;
                            0   a1_low   eps1_high  d1_low   eps2_high  d2_low;
                            0   a1_low   eps1_high  d1_low   eps2_high  d2_high;
                            0   a1_low   eps1_high  d1_high  eps2_low   d2_low;
                            0   a1_low   eps1_high  d1_high  eps2_low   d2_high;
                            0   a1_low   eps1_high  d1_high  eps2_high  d2_low;
                            0   a1_low   eps1_high  d1_high  eps2_high  d2_high;
                            0   a1_high   eps1_low   d1_low   eps2_low   d2_low;
                            0   a1_high   eps1_low   d1_low   eps2_low   d2_high;
                            0   a1_high   eps1_low   d1_low   eps2_high  d2_low;
                            0   a1_high   eps1_low   d1_low   eps2_high  d2_high;
                            0   a1_high   eps1_low   d1_high  eps2_low   d2_low;
                            0   a1_high   eps1_low   d1_high  eps2_low   d2_high;
                            0   a1_high   eps1_low   d1_high  eps2_high  d2_low;
                            0   a1_high   eps1_low   d1_high  eps2_high  d2_high;
                            0   a1_high   eps1_high  d1_low   eps2_low   d2_low;
                            0   a1_high   eps1_high  d1_low   eps2_low   d2_high;
                            0   a1_high   eps1_high  d1_low   eps2_high  d2_low;
                            0   a1_high   eps1_high  d1_low   eps2_high  d2_high;
                            0   a1_high   eps1_high  d1_high  eps2_low   d2_low;
                            0   a1_high   eps1_high  d1_high  eps2_low   d2_high;
                            0   a1_high   eps1_high  d1_high  eps2_high  d2_low;
                            0   a1_high   eps1_high  d1_high  eps2_high  d2_high;
                            ];

                        VERTICES = VERTICES';
                        polyhedra_init(:,:,i) = VERTICES;

                        STEPS = 1000;
                        t = 0;

                        for k = 1:STEPS
                            VERTICES = C*VERTICES + b;
                            t = t + T;
                        end

                        % store the resulting 6x32 vertex matrix into the i-th polyhedron
                        polyhedra(:,:,i) = VERTICES;

                        i=i+1;

                        %if i >= 3
                        %    break
                        %end

                    end
                end

            end
        end
    end
end

% ensure output folder exists
if ~exist('plots','dir')
    mkdir('plots');
end

% 78126
for i = 1:5^6
    if rand() <= 0.998
        continue
    end

    % create invisible figure
    fig = figure('Visible','off', 'Units', 'pixels', 'Position', [100 100 800 600]);

    % build point clouds (each is 32 x 2)
    initial_points = [polyhedra_init(4,:,i); polyhedra_init(6,:,i)]';
    final_points   = [polyhedra(4,:,i);       polyhedra(6,:,i)]';

    % plot on invisible axes
    ax = axes('Parent', fig);
    hold(ax, 'on');

    % convex hulls only if at least 3 points (convhull requires >=3)
    if size(initial_points,1) >= 3
        k_initial = convhull(initial_points(:,1), initial_points(:,2));
        fill(ax, initial_points(k_initial,1), initial_points(k_initial,2), ...
            'b', 'FaceAlpha', 0.1, 'EdgeColor', 'b', 'HandleVisibility','off');
    end
    if size(final_points,1) >= 3
        k_final = convhull(final_points(:,1), final_points(:,2));
        fill(ax, final_points(k_final,1), final_points(k_final,2), ...
            'r', 'FaceAlpha', 0.1, 'EdgeColor', 'r', 'HandleVisibility','off');
    end

    % points
    plot(ax, initial_points(:,1), initial_points(:,2), 'o', ...
        'MarkerFaceColor','b', 'MarkerEdgeColor','b', 'HandleVisibility','off');
    plot(ax, final_points(:,1), final_points(:,2), 'x', ...
        'LineWidth',1.5, 'HandleVisibility','off');

    % labels and grid (won't display because figure is invisible)
    xlabel(ax, 'd_1');
    ylabel(ax, 'd_2');
    grid(ax, 'on');

    % make printed output match on-screen size
    set(fig, 'PaperPositionMode', 'auto');

    % save to PostScript (color)
    fname = fullfile('plots', sprintf('plot_%d.ps', i));
    print(fig, fname, '-dpsc2', '-r300');

    % close invisible figure to free memory
    close(fig);

end
