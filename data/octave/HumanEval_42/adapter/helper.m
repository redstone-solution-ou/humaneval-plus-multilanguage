function check(c, l, expected)
    result = incr_list(l);
    ok = isnumeric(result) && numel(result) == numel(expected);
    if ok && ~isempty(expected)
        ok = isrow(result);
        if ok
            tol = 1e-06 + 1e-7 * abs(expected);
            ok = all(abs(double(result) - expected) <= tol);
        end
    end
    if ~ok
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function text = show_value(value)
    if (isnumeric(value) || islogical(value) || ischar(value)) && ndims(value) == 2
        text = mat2str(value);
    else
        text = sprintf('a value of class %s and size %s', class(value), mat2str(size(value)));
    end
end
