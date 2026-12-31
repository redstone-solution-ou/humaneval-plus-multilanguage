function check(c, text, expected)
    result = fix_spaces(text);
    if isempty(expected)
        ok = ischar(result) && isempty(result);
    else
        ok = ischar(result) && isequal(result, expected);
    end
    if ~ok
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function s = show_value(value)
    if ischar(value) && (isempty(value) || size(value, 1) == 1)
        s = ['''', reshape(value, 1, []), ''''];
    elseif (isnumeric(value) || islogical(value) || ischar(value)) && ndims(value) == 2
        s = mat2str(value);
    else
        s = ['a value of class ', class(value)];
    end
end
