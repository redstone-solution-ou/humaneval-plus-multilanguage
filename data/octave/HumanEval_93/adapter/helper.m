function check(c, message, expected)
    result = encode(message);
    if isempty(expected)
        ok = ischar(result) && isempty(result);
    else
        ok = ischar(result) && isequal(size(result), size(expected)) ...
            && all(result == expected);
    end
    if ~ok
        error('case %d: encode returned %s, expected %s', c, ...
            show_value(result), show_value(expected));
    end
end

function text = show_value(value)
    if ischar(value) && (isempty(value) || size(value, 1) == 1)
        text = ['''', value, ''''];
    else
        text = [class(value), ' value: ', strtrim(evalc('disp(value)'))];
    end
end
