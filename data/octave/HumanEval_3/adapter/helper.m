function check(c, operations, expected)
    result = below_zero(operations);
    if ~((islogical(result) || isnumeric(result)) && isscalar(result) && result == expected)
        error('case %d: below_zero returned %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function s = show_value(value)
    if islogical(value) && isscalar(value)
        if value
            s = 'true';
        else
            s = 'false';
        end
    elseif (isnumeric(value) || islogical(value) || ischar(value)) && ndims(value) == 2
        s = mat2str(value);
    else
        s = sprintf('a value of class %s', class(value));
    end
end
