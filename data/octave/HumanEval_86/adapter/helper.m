function check(c, s, expected)
    result = anti_shuffle(s);
    ok = ischar(result) && (strcmp(result, expected) || (isempty(result) && isempty(expected)));
    if ~ok
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function text = show_value(value)
    if ischar(value)
        text = ['''', reshape(value, 1, []), ''''];
    else
        text = [class(value), ' ', strtrim(disp(value))];
    end
end
