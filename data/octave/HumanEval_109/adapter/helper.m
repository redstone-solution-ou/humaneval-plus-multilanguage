function check(c, arr, expected)
    result = move_one_ball(arr);
    if ~isequal(result, expected)
        error('case %d: got %s, expected %s', c, to_text(result), to_text(expected));
    end
end

function text = to_text(value) %#ok<INUSD>
    text = strtrim(evalc('disp(value)'));
end
