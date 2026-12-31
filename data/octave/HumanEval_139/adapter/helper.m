function check(c, n, expected)
    result = special_factorial(n);
    if ~(isnumeric(result) && isscalar(result) && isequal(result, expected))
        error('case %d: special_factorial(%d) returned %s, expected %s', ...
            c, n, describe(result), describe(expected));
    end
end

function text = describe(value)
    if (isnumeric(value) || islogical(value) || ischar(value)) && ndims(value) == 2
        text = mat2str(value, 17);
    else
        text = sprintf('a value of class %s', class(value));
    end
end
