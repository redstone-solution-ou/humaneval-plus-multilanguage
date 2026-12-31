function check(c, a, expected)
    result = is_multiply_prime(a);
    if ~((islogical(result) || isnumeric(result)) && isscalar(result) && isequal(result, expected))
        error('case %d: is_multiply_prime(%d) returned %s, expected %s', ...
            c, a, describe(result), describe(expected));
    end
end

function text = describe(value)
    if islogical(value) && isscalar(value)
        if value
            text = 'true';
        else
            text = 'false';
        end
    elseif isnumeric(value) || islogical(value) || ischar(value)
        text = mat2str(value);
    else
        text = sprintf('a value of class %s', class(value));
    end
end
