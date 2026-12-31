function check(c, s, expected)
    result = digitSum(s);
    if ~(isnumeric(result) && isscalar(result) && result == expected)
        error('case %d: got %s, expected %s', c, describe(result), describe(expected));
    end
end

function text = describe(value)
    if (isnumeric(value) || islogical(value) || ischar(value)) && ndims(value) == 2
        text = mat2str(value, 17);
    else
        text = sprintf('a value of class %s', class(value));
    end
end
