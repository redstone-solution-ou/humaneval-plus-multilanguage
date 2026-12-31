function check(c, operator, operand, expected)
    result = do_algebra(operator, operand);
    if ~((isnumeric(result) || islogical(result)) && isequal(result, expected))
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function text = show_value(value)
    if (isnumeric(value) || islogical(value)) && ndims(value) == 2
        text = mat2str(value, 17);
    elseif ischar(value) && size(value, 1) <= 1
        text = ['''', value, ''''];
    else
        text = ['a value of class ', class(value)];
    end
end
