function check(c, lst, expected)
    result = add(lst);
    if ~(isnumeric(result) && isequal(result, expected))
        error('case %d: got %s, expected %s', c, show(result), show(expected));
    end
end

function text = show(value) %#ok<INUSD>
    text = strtrim(evalc('disp(value)'));
end
