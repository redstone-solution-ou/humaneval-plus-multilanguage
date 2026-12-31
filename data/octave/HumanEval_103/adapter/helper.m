function check(c, n, m, expected)
    result = rounded_avg(n, m);
    if ischar(expected)
        ok = ischar(result) && strcmp(result, expected);
    else
        ok = isnumeric(result) && isequal(result, expected);
    end
    if ~ok
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function text = show_value(value)
    if ischar(value) && size(value, 1) == 1
        text = ['''', value, ''''];
    else
        text = [strtrim(evalc('disp(value)')), ' (', class(value), ')'];
    end
end
