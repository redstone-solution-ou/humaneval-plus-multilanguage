function check(c, x, n, expected)
    result = is_simple_power(x, n);
    if ~((islogical(result) || isnumeric(result)) && isequal(result, expected))
        error('case %d: is_simple_power(%.17g, %.17g) returned %s, expected %s', ...
            c, x, n, show_value(result), show_value(expected));
    end
end

function s = show_value(v)
    if (islogical(v) || isnumeric(v) || ischar(v)) && ndims(v) == 2
        s = mat2str(v);
    else
        s = sprintf('a value of class %s', class(v));
    end
end
