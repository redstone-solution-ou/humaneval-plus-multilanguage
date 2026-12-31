function check(c, decimal, expected)
    result = decimal_to_binary(decimal);
    if ~(ischar(result) && isequal(result, expected))
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function text = show_value(value)
    if ischar(value) && (isrow(value) || isempty(value))
        text = ['''', reshape(value, 1, []), ''''];
    else
        text = [class(value), ' ', strtrim(evalc('disp(value)'))];
    end
end
