function check(c, strings, expected)
    result = longest(strings);
    if ischar(expected)
        if isempty(expected)
            ok = ischar(result) && isempty(result);
        else
            ok = ischar(result) && isequal(result, expected);
        end
    else
        ok = isnumeric(result) && isempty(result);
    end
    if ~ok
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function s = show_value(v)
    if ischar(v) && size(v, 1) <= 1
        s = ['''', v, ''''];
    elseif (isnumeric(v) || islogical(v) || ischar(v)) && ndims(v) == 2
        s = mat2str(v);
    else
        s = ['a value of class ', class(v)];
    end
end
