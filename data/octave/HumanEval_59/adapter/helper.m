function check(c, n, expected)
    result = largest_prime_factor(n);
    if ~(isnumeric(result) && isscalar(result) && result == expected)
        if isnumeric(result) || islogical(result)
            shown = mat2str(result);
        elseif ischar(result)
            shown = ['''' result(:).' ''''];
        else
            shown = ['a value of class ' class(result)];
        end
        error('case %d: largest_prime_factor(%d) returned %s, expected %d', c, n, shown, expected);
    end
end
