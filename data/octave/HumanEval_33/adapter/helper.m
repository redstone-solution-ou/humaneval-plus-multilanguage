function check(c, l, expected)
    result = sort_third(l);
    ok = (isnumeric(result) || islogical(result)) && isreal(result);
    if ok
        if isempty(expected)
            ok = isempty(result);
        else
            ok = isequal(size(result), size(expected));
            if ok
                r = double(result);
                tol = 1e-06 + 1e-7 * abs(expected);
                ok = all((r == expected) | (abs(r - expected) <= tol));
            end
        end
    end
    if ~ok
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function s = show_value(v)
    if (isnumeric(v) || islogical(v) || ischar(v)) && ndims(v) == 2
        s = mat2str(v, 17);
    else
        s = sprintf('a value of class %s with %d elements', class(v), numel(v));
    end
end
