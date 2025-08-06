function latex_str = tolatex(A, d)
    % TOLATEX Convert a system of inequalities Ax <= d to LaTeX format
    % Input:
    %   A: matrix of coefficients (m x n)
    %   d: vector of bounds (m x 1)
    % Output:
    %   latex_str: string containing the LaTeX representation
    
    [m, n] = size(A);
    latex_str = ['\begin{cases}' newline];
    
    for i = 1:m
        % Get the coefficients for this inequality
        coeffs = A(i,:);
        
        % Start building this inequality
        terms = [];
        
        % Add each term
        for j = 1:n
            coeff = coeffs(j);
            
            % Skip if coefficient is zero
            if coeff == 0
                continue
            end
            
            % Format the coefficient
            if coeff == 1
                if isempty(terms)
                    term = sprintf('x_%d', j);
                else
                    term = sprintf('+x_%d', j);
                end
            elseif coeff == -1
                term = sprintf('-x_%d', j);
            else
                if isempty(terms) || coeff < 0
                    term = sprintf('%.2fx_%d', coeff, j);
                else
                    term = sprintf('+%.2fx_%d', coeff, j);
                end
            end
            
            terms = [terms term];
        end
        
        % If no terms were added (all coefficients were zero)
        if isempty(terms)
            terms = '0';
        end
        
        % Add the inequality and the bound
        latex_str = [latex_str sprintf('%s &\\leq %.2f \\\\', terms, d(i)) newline];
    end
    
    latex_str = [latex_str '\end{cases}'];
    
    % Clean up any potential .00 decimals
    latex_str = regexprep(latex_str, '\.00', '');
end
