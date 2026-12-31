function check(c, t, expected)
    result = decode_cyclic(t);
    % Empty strings are equal whatever their size (0x0 or 1x0).
    same = ischar(result) && ...
        ((isempty(result) && isempty(expected)) || isequal(result, expected));
    if ~same
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function text = show_value(x)
    if ischar(x)
        text = ['''', reshape(x, 1, []), ''''];
    else
        text = [class(x), ' ', strtrim(evalc('disp(x)'))];
    end
end
