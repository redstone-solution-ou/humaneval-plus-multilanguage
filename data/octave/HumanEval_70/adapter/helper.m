function check(c, lst, expected)
    result = strange_sort_list(lst);
    if isempty(expected)
        ok = isnumeric(result) && isempty(result);
    else
        ok = isnumeric(result) && isequal(result, expected);
    end
    if ~ok
        error('case %d: got %s, expected %s', c, show(result), show(expected));
    end
end

function text = show(value)
    if isnumeric(value) || islogical(value) || ischar(value)
        text = mat2str(value, 17);
    else
        text = sprintf('a value of class %s', class(value));
    end
end
