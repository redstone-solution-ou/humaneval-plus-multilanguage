function check(c, s, expected)
    result = solve(s);
    same = ischar(result) && ((isempty(result) && isempty(expected)) || isequal(result, expected));
    if ~same
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function text = show_value(value)
    if ischar(value) && (isempty(value) || size(value, 1) == 1)
        text = ['''', value, ''''];
    elseif (isnumeric(value) || islogical(value) || ischar(value)) && ndims(value) == 2
        text = mat2str(value);
    else
        text = ['a value of class ', class(value)];
    end
end
