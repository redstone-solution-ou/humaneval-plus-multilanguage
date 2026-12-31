function check(c, xs, expected)
    result = derivative(xs);
    ok = isnumeric(result) && isreal(result);
    if ok
        if isempty(expected)
            ok = isempty(result);
        else
            ok = isequal(size(result), size(expected));
        end
    end
    if ok && ~isempty(expected)
        tol = 1e-06 + 1e-7 * abs(expected);
        ok = all(abs(double(result) - expected) <= tol);
    end
    if ~ok
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function s = show_value(v)
    if (isnumeric(v) || islogical(v) || ischar(v)) && ndims(v) == 2
        s = mat2str(v, 17);
    else
        s = sprintf('a value of class %s and size %s', class(v), mat2str(size(v)));
    end
end
