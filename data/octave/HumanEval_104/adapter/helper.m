function check(c, x, expected)
    result = unique_digits(x);
    if isempty(expected)
        ok = isnumeric(result) && isempty(result);
    else
        ok = isnumeric(result) && isreal(result) && isequal(size(result), size(expected)) && all(result == expected);
    end
    if ~ok
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function s = show_value(v)
    if isnumeric(v) || islogical(v) || ischar(v)
        s = mat2str(v, 17);
    else
        s = sprintf('a value of class %s', class(v));
    end
end
