function check(c, n, expected)
    result = digits(n);
    if ~(isnumeric(result) && isequal(result, expected))
        error('case %d: digits(%s) returned %s, expected %s', ...
            c, show_value(n), show_value(result), show_value(expected));
    end
end

function s = show_value(v)
    if (isnumeric(v) || islogical(v) || ischar(v)) && ndims(v) == 2
        s = mat2str(v, 17);
    else
        s = sprintf('a value of class %s', class(v));
    end
end
