function check(c, x, n, expected)
    result = simplify(x, n);
    if ~(islogical(result) && isscalar(result) && result == expected)
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function s = show_value(v)
    if (islogical(v) || isnumeric(v) || ischar(v)) && ndims(v) == 2
        s = mat2str(v);
        if ~islogical(v)
            s = [s, ' (', class(v), ')'];
        end
    else
        s = ['a value of class ', class(v)];
    end
end
