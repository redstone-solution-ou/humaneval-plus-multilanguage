function check(c, grades, expected)
    result = numerical_letter_grade(grades);
    ok = iscellstr(result) && numel(result) == numel(expected);
    if ok
        for k = 1:numel(expected)
            if ~strcmp(result{k}, expected{k})
                ok = false;
                break;
            end
        end
    end
    if ~ok
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function text = show_value(value)
    if iscellstr(value)
        quoted = cellfun(@(s) ['''' reshape(s, 1, []) ''''], reshape(value, 1, []), 'UniformOutput', false);
        text = ['{' strjoin(quoted, ', ') '}'];
    elseif (isnumeric(value) || islogical(value) || ischar(value)) && ndims(value) == 2
        text = mat2str(value);
    else
        text = sprintf('a value of class %s with %d elements', class(value), numel(value));
    end
end
