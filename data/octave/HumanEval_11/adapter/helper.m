function check(c, a, b, expected)
    result = string_xor(a, b);
    ok = ischar(result) && ...
        (strcmp(result, expected) || (isempty(result) && isempty(expected)));
    if ~ok
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function text = show_value(value)
    if ischar(value)
        text = ['''', reshape(value, 1, []), ''''];
    elseif (isnumeric(value) || islogical(value)) && ndims(value) == 2
        text = [class(value), ' ', mat2str(full(value))];
    else
        text = ['a value of class ', class(value)];
    end
end
