function check(c, n, expected)
    result = sum_to_n(n);
    if ~(isnumeric(result) && isreal(result) && isscalar(result) && result == expected)
        if isnumeric(result) || islogical(result) || ischar(result)
            shown = mat2str(result, 17);
        else
            shown = ['a value of class ', class(result)];
        end
        error('case %d: sum_to_n(%.17g) returned %s, expected %.17g', c, n, shown, expected);
    end
end
