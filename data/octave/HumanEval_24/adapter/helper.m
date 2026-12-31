function check(c, n, expected)
    result = largest_divisor(n);
    if ~((isnumeric(result) || islogical(result)) && isscalar(result) && result == expected)
        if isnumeric(result) || islogical(result) || ischar(result)
            shown = mat2str(result);
        else
            shown = ['a value of class ', class(result)];
        end
        error('case %d: largest_divisor(%d) returned %s, expected %d', c, n, shown, expected);
    end
end
