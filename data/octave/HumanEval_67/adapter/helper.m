function check(c, s, n, expected)
    result = fruit_distribution(s, n);
    if ~((isnumeric(result) || islogical(result)) && isscalar(result) && result == expected)
        error('case %d: got %s, expected %s', c, describe(result), describe(expected));
    end
end

function text = describe(value)
    if isnumeric(value) || islogical(value) || ischar(value)
        text = mat2str(value);
    else
        text = ['a value of class ', class(value)];
    end
end
