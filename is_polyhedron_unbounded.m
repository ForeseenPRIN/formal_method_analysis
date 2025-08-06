function [is_unbounded, direction] = is_polyhedron_unbounded(A)
    % Check if a polyhedron Ax <= d is unbounded
    % Input:
    %   A: matrix of coefficients
    % Output:
    %   is_unbounded: true if the polyhedron is unbounded
    %   direction: a recession direction if unbounded, [] otherwise
    
    [m, n] = size(A);
    
    % To find a recession direction y, we solve:
    % max 1'y
    % s.t. Ay <= 0
    %      -1 <= y <= 1    (to bound the problem)
    
    % Set up the LP
    % [y]
    c = ones(n, 1);        % objective: sum of y
    
    % Constraints matrix: [A; I; -I]
    AA = [A; eye(n); -eye(n)];
    
    % Right hand side: [0; 1; 1]
    bb = [zeros(m, 1); ones(n, 1); ones(n, 1)];
    
    % Solve the LP
    options = optimoptions('linprog', 'Display', 'off');
    [y, fval, exitflag] = linprog(-c, AA, bb, [], [], [], [], options);
    
    if exitflag == 1 && -fval > 1e-10  % if we found a direction and objective is positive
        is_unbounded = true;
        direction = y;
    else
        is_unbounded = false;
        direction = [];
    end
    
    if is_unbounded
        % Verify the direction is actually a recession direction
        if max(A * direction) > 1e-10
            %warning('Numerical issues in unboundedness check');
            is_unbounded = false;
            direction = [];
        end
    end
end
