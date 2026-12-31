function check(c, v, expected)
    result = unique(v);
    if ~same_row(result, expected)
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function ok = same_row(result, expected)
    ok = false;
    if ~isnumeric(result)
        return;
    end
    if isempty(expected)
        ok = isempty(result);
        return;
    end
    if ~isequal(size(result), size(expected))
        return;
    end
    r = double(result);
    near = isfinite(r) & isfinite(expected) & ...
        abs(r - expected) <= 1e-06 + 1e-7 * abs(expected);
    ok = all(r == expected | near | (isnan(r) & isnan(expected)));
end

function s = show_value(x)
    if isnumeric(x) || islogical(x)
        s = sprintf('%s %s [%s]', sprintf('%dx%d', size(x, 1), size(x, 2)), ...
            class(x), strtrim(sprintf('%.17g ', double(x))));
    elseif ischar(x)
        s = sprintf('char ''%s''', x(:).');
    else
        s = sprintf('a value of class %s', class(x));
    end
end
