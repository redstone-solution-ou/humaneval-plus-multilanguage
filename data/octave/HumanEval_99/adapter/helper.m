function check(c, value, expected)
    result = closest_integer(value);
    if ~(isnumeric(result) && isscalar(result) && isequal(result, expected))
        error('case %d: closest_integer returned %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function text = show_value(x)
    if (isnumeric(x) || islogical(x) || ischar(x)) && ndims(x) == 2
        text = mat2str(x, 17);
    else
        text = sprintf('a value of class %s', class(x));
    end
end
