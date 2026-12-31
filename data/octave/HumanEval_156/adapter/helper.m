function check(c, number, expected)
    result = int_to_mini_roman(number);
    if ~(ischar(result) && isequal(size(result), size(expected)) && strcmp(result, expected))
        if ischar(result)
            shown = ['''', reshape(result, 1, []), ''''];
        else
            shown = strtrim(disp_text(result));
        end
        error('case %d: int_to_mini_roman(%d) returned %s, expected ''%s''', c, number, shown, expected);
    end
end

function text = disp_text(value)
    if isnumeric(value) || islogical(value)
        text = [class(value), ' ', mat2str(value(:).')];
    else
        text = ['a value of class ', class(value)];
    end
end
