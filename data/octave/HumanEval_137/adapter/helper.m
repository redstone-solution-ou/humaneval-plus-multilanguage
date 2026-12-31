function check(c, a, b, expected)
    result = compare_one(a, b);
    if ischar(expected)
        ok = ischar(result) && strcmp(result, expected);
    elseif isempty(expected)
        ok = isnumeric(result) && isempty(result);
    else
        ok = isa(result, 'double') && isscalar(result) && isreal(result) ...
            && close_to(result, expected);
    end
    if ~ok
        error('case %d: got %s, expected %s', c, show(result), show(expected));
    end
end

function ok = close_to(x, y)
    if isnan(y)
        ok = isnan(x);
    elseif isinf(y) || isinf(x)
        ok = (x == y);
    else
        ok = abs(x - y) <= 1e-06 + 1e-7 * abs(y);
    end
end

function text = show(value)
    if (ischar(value) || isnumeric(value) || islogical(value)) && ndims(value) <= 2
        text = mat2str(value, 17);
    else
        text = ['a value of class ' class(value)];
    end
end
