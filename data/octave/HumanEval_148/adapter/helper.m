function check(c, planet1, planet2, expected)
    result = bf(planet1, planet2);
    ok = iscell(result) && numel(result) == numel(expected);
    if ok && ~isempty(expected)
        ok = isrow(result);
    end
    if ok
        for k = 1:numel(expected)
            if ~ischar(result{k}) || ~strcmp(result{k}, expected{k})
                ok = false;
                break;
            end
        end
    end
    if ~ok
        error('case %d: bf returned %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function s = show_value(v)
    if iscell(v)
        parts = cell(1, numel(v));
        for k = 1:numel(v)
            parts{k} = show_value(v{k});
        end
        s = ['{', strjoin(parts, ', '), '}'];
    elseif ischar(v)
        s = ['''', reshape(v, 1, []), ''''];
    elseif isnumeric(v) || islogical(v)
        s = mat2str(v);
    else
        s = ['<', class(v), '>'];
    end
end
