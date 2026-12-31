function check(c, lst, x, expected)
    result = get_row(lst, x);
    if isempty(expected)
        ok = isnumeric(result) && isempty(result);
    else
        ok = isnumeric(result) && isequal(result, expected);
    end
    if ~ok
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function s = show_value(v)
    if (isnumeric(v) || islogical(v) || ischar(v)) && ndims(v) == 2
        s = mat2str(v);
    else
        s = sprintf('a value of class %s and size %s', class(v), mat2str(size(v)));
    end
end
