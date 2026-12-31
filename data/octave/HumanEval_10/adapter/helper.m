function check(c, str, expected)
    result = make_palindrome(str);
    if isempty(expected)
        ok = ischar(result) && isempty(result);
    else
        ok = ischar(result) && isequal(result, expected);
    end
    if ~ok
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function text = show_value(value)
    if ischar(value)
        text = ['''', reshape(value, 1, []), ''''];
    elseif (isnumeric(value) || islogical(value)) && ndims(value) == 2
        text = [class(value), ' ', mat2str(value)];
    else
        text = ['a value of class ', class(value)];
    end
end
