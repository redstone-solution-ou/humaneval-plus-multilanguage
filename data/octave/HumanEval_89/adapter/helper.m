function check(c, s, expected)
    result = encrypt(s);
    if isempty(expected)
        ok = ischar(result) && isempty(result);
    else
        ok = ischar(result) && isequal(result, expected);
    end
    if ~ok
        error('case %d: got %s, expected %s', c, describe(result), describe(expected));
    end
end

function text = describe(value)
    if ischar(value)
        text = ['''', reshape(value, 1, []), ''''];
        if ~isempty(value) && size(value, 1) ~= 1
            text = [text, ' (not a row vector)'];
        end
    elseif isnumeric(value) || islogical(value)
        text = [class(value), ' ', mat2str(reshape(value, 1, []))];
    else
        text = ['a value of class ', class(value)];
    end
end
