function check(c, numbers, expected)
    result = rolling_max(numbers);
    if isempty(expected)
        ok = isnumeric(result) && isempty(result);
    else
        ok = isnumeric(result) && isequal(result, expected);
    end
    if ~ok
        error('case %d: got %s, expected %s', c, show(result), show(expected));
    end
end

function text = show(value)
    if isnumeric(value) || islogical(value) || ischar(value)
        text = mat2str(value);
    else
        text = ['a value of class ', class(value)];
    end
end
