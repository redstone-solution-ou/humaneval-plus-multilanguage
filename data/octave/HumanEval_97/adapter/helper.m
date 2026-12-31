function check(c, a, b, expected)
    result = multiply(a, b);
    if ~((isnumeric(result) || islogical(result)) && isscalar(result) && result == expected)
        if isnumeric(result) || islogical(result) || ischar(result)
            shown = mat2str(result);
        else
            shown = ['a value of class ', class(result)];
        end
        error('case %d: multiply(%.17g, %.17g) returned %s, expected %.17g', ...
            c, a, b, shown, expected);
    end
end
