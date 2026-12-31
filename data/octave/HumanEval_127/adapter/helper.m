function check(c, interval1, interval2, expected)
    result = intersection(interval1, interval2);
    if ~(ischar(result) && isequal(size(result), size(expected)) && strcmp(result, expected))
        error('case %d: intersection(%s, %s) returned %s, expected %s', ...
            c, mat2str(interval1, 17), mat2str(interval2, 17), ...
            show_value(result), show_value(expected));
    end
end

function text = show_value(value)
    if ischar(value) && (isrow(value) || isempty(value))
        text = ['''', value, ''''];
    elseif (isnumeric(value) || islogical(value)) && ismatrix(value)
        text = mat2str(value, 17);
    else
        text = ['a value of class ', class(value), ' and size ', mat2str(size(value))];
    end
end
