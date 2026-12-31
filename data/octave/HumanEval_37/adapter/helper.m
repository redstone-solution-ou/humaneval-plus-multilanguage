function check(c, l, expected)
    result = sort_even(l);
    ok = isnumeric(result);
    if ok
        if isempty(expected)
            ok = isempty(result);
        else
            ok = isequal(size(result), size(expected)) && ...
                all(abs(double(result) - expected) <= 1e-06 + 1e-7 * abs(expected));
        end
    end
    if ~ok
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function s = show_value(x)
    if (isnumeric(x) || islogical(x) || ischar(x)) && ndims(x) == 2
        s = mat2str(x);
    else
        s = sprintf('a value of class %s and size %s', class(x), mat2str(size(x)));
    end
end
