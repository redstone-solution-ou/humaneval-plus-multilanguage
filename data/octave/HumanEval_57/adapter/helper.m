function check(c, l, expected)
    result = monotonic(l);
    if ~((islogical(result) || isnumeric(result)) && isscalar(result) && isequal(result, expected))
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function s = show_value(v)
    if (islogical(v) || isnumeric(v) || ischar(v)) && ndims(v) == 2
        s = mat2str(v);
    else
        s = sprintf('a value of class %s', class(v));
    end
end
