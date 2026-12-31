function check(c, n, expected)
    result = is_prime(n);
    if ~((islogical(result) || isnumeric(result)) && isscalar(result) && isequal(result, expected))
        error('case %d: is_prime(%.0f) returned %s, expected %s', c, n, show_value(result), show_value(expected));
    end
end

function text = show_value(value)
    if (islogical(value) || isnumeric(value) || ischar(value)) && ndims(value) == 2
        text = mat2str(value);
    else
        text = sprintf('a value of class %s', class(value));
    end
end
