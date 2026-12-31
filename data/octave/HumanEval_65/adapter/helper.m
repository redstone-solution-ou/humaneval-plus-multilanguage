function check(c, x, shift, expected)
    result = circular_shift(x, shift);
    if ~(ischar(result) && strcmp(result, expected))
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function text = show_value(value)
    if ischar(value) && (isrow(value) || isempty(value))
        text = ['''', reshape(value, 1, []), ''''];
    else
        text = sprintf('a value of class %s and of size %s', class(value), mat2str(size(value)));
    end
end
