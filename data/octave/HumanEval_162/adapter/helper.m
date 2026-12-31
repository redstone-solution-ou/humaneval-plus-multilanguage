function check(c, text, expected)
    result = string_to_md5(text);
    if ischar(expected)
        ok = ischar(result) && strcmp(result, expected);
    else
        ok = isnumeric(result) && isempty(result);
    end
    if ~ok
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function s = show_value(x)
    if ischar(x)
        s = ['''', x(:).', ''''];
    elseif isnumeric(x) && isempty(x)
        s = '[]';
    else
        s = strtrim(evalc('disp(x)'));
    end
end
