function check(c, strings, expected)
    result = concatenate(strings);
    % Empty char arrays are equal whatever their size is (0x0 or 1x0).
    ok = ischar(result) && ...
        (isequal(result, expected) || (isempty(result) && isempty(expected)));
    if ~ok
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function text = show_value(value)
    if ischar(value) && (isempty(value) || size(value, 1) == 1)
        text = ['''', value, ''''];
    else
        text = sprintf('%s (%s)', strtrim(evalc('disp(value)')), class(value));
    end
end
