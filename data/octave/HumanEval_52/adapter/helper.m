function check(c, l, t, expected)
    result = below_threshold(l, t);
    if ~isequal(result, expected)
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function text = show_value(value)
    text = strtrim(evalc('disp(value)'));
end
