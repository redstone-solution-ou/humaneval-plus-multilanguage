function check(c, strings, prefix, expected)
    result = filter_by_prefix(strings, prefix);
    if ~same_strings(result, expected)
        error('case %d: got %s, expected %s', c, describe(result), describe(expected));
    end
end

function ok = same_strings(result, expected)
    ok = iscell(result) && numel(result) == numel(expected);
    if ~ok
        return;
    end
    for k = 1:numel(expected)
        r = result{k};
        e = expected{k};
        if ~ischar(r)
            ok = false;
        elseif isempty(e)
            ok = isempty(r);
        else
            ok = isequal(r, e);
        end
        if ~ok
            return;
        end
    end
end

function text = describe(value)
    if iscell(value) && isempty(value)
        text = '{}';
    elseif iscellstr(value)
        parts = cell(1, numel(value));
        for k = 1:numel(value)
            parts{k} = ['''', reshape(value{k}, 1, []), ''''];
        end
        text = ['{', strjoin(parts, ', '), '}'];
    else
        text = sprintf('%s value %s', class(value), strtrim(evalc('disp(value)')));
    end
end
