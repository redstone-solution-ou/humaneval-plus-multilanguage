function check(c, file_name, expected)
    result = file_name_check(file_name);
    if ~(ischar(result) && strcmp(result, expected))
        error('case %d: got %s, expected ''%s''', c, describe(result), expected);
    end
end

function text = describe(value)
    if ischar(value) && (isempty(value) || size(value, 1) == 1)
        text = ['''', value, ''''];
    else
        text = [class(value), ' ', strtrim(evalc('disp(value)'))];
    end
end
