function check(c, str, expected)
    result = all_prefixes(str);
    ok = iscell(result) && numel(result) == numel(expected);
    if ok
        for k = 1:numel(expected)
            if ~ischar(result{k}) || ~strcmp(result{k}, expected{k})
                ok = false;
                break;
            end
        end
    end
    if ~ok
        error('case %d: got %s, expected %s', c, format_value(result), format_value(expected));
    end
end

function text = format_value(value)
    if ischar(value) && (isempty(value) || size(value, 1) == 1)
        text = ['''', value, ''''];
    elseif iscell(value)
        text = '{';
        for k = 1:numel(value)
            if k > 1
                text = [text, ', '];
            end
            text = [text, format_value(value{k})];
        end
        text = [text, '}'];
    else
        text = strtrim(evalc('disp(value)'));
    end
end
