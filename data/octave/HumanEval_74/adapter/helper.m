function check(c, lst1, lst2, expected)
    result = total_match(lst1, lst2);
    if ~same_strings(result, expected)
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function ok = same_strings(result, expected)
    ok = false;
    if ~iscell(result) || numel(result) ~= numel(expected)
        return;
    end
    if ~isempty(result) && ~isvector(result)
        return;
    end
    for k = 1:numel(expected)
        a = result{k};
        b = expected{k};
        if ~ischar(a)
            return;
        end
        if isempty(a) && isempty(b)
            continue;
        end
        if ~strcmp(a, b)
            return;
        end
    end
    ok = true;
end

function s = show_value(x)
    if iscell(x)
        parts = cell(1, numel(x));
        for k = 1:numel(x)
            parts{k} = show_value(x{k});
        end
        if isempty(parts)
            s = '{}';
        else
            s = ['{', strjoin(parts, ', '), '}'];
        end
    elseif ischar(x)
        s = ['''', reshape(x, 1, []), ''''];
    elseif isnumeric(x) || islogical(x)
        s = mat2str(x);
    else
        s = ['<', class(x), '>'];
    end
end
