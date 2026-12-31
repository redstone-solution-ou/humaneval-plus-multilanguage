function check(c, s, expected)
    result = words_string(s);
    ok = iscell(result) && numel(result) == numel(expected);
    if ok
        for k = 1:numel(expected)
            if ~(ischar(result{k}) && strcmp(result{k}, expected{k}))
                ok = false;
                break;
            end
        end
    end
    if ~ok
        error('case %d: got %s, expected %s', c, ...
            format_value(result), format_value(expected));
    end
end

function text = format_value(value)
    if iscell(value) && isempty(value)
        text = '{}';
    elseif iscellstr(value)
        text = '{';
        for k = 1:numel(value)
            word = value{k};
            if k > 1
                text = [text, ', '];
            end
            text = [text, '''', word(:).', ''''];
        end
        text = [text, '}'];
    elseif ischar(value)
        text = ['''', value(:).', ''''];
    elseif isnumeric(value) && ndims(value) == 2
        text = mat2str(value);
    else
        text = ['a value of class ', class(value)];
    end
end
