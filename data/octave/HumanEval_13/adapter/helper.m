function check(c, a, b, expected)
    result = greatest_common_divisor(a, b);
    if ~((isnumeric(result) || islogical(result)) && isreal(result) ...
            && isscalar(result) && result == expected)
        if isnumeric(result) || islogical(result) || ischar(result)
            shown = mat2str(result);
        else
            shown = ['a value of class ', class(result)];
        end
        error('case %d: greatest_common_divisor(%.0f, %.0f) returned %s, expected %.0f', ...
            c, a, b, shown, expected);
    end
end
