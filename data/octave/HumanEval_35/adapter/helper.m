function check(c, l, expected)
    result = max_element(l);
    ok = isnumeric(result) && isreal(result) && isscalar(result);
    if ok
        r = double(result);
        ok = isequal(r, expected) || ...
            abs(r - expected) <= 1e-06 + 1e-7 * abs(expected);
    end
    if ~ok
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function s = show_value(x)
    if (isnumeric(x) || islogical(x) || ischar(x)) && ndims(x) == 2
        s = mat2str(x, 17);
    else
        s = sprintf('a value of class %s', class(x));
    end
end
