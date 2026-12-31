function check(c, numbers, delimiter, expected)
    result = intersperse(numbers, delimiter);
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
    if (isnumeric(value) || islogical(value) || ischar(value)) && ndims(value) == 2
        text = mat2str(value, 17);
    else
        text = sprintf('a value of class %s and size %s', class(value), mat2str(size(value)));
    end
end
