function check(c, numbers, threshold, expected)
    result = has_close_elements(numbers, threshold);
    if ~((islogical(result) || isnumeric(result)) && isscalar(result) && result == expected)
        error('case %d: got %s, expected %s', c, describe(result), describe(expected));
    end
end

function text = describe(value)
    if (islogical(value) || isnumeric(value)) && ismatrix(value)
        text = mat2str(value);
    else
        text = sprintf('a value of class %s', class(value));
    end
end
