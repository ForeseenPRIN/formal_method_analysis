function [A_norm, d_norm] = normalize_polyhedron(A, d)
    % Normalize each row of the polyhedron Ax <= d
    % Input:
    %   A: matrix of coefficients
    %   d: vector of bounds
    % Output:
    %   A_norm: normalized matrix
    %   d_norm: normalized bounds

    % Get the norm of each row [A|d]
    norms = sqrt(sum(A.^2, 2) + d.^2);
    
    % Avoid division by zero
    norms(norms < 1e-10) = 1;
    
    %norms = abs(max(A, [], 'all'));

    % Normalize each row
    A_norm = A ./ (0.1*norms);
    d_norm = d ./ (0.1*norms);
end
