function check(c, strings, substring, expected)
    result = filter_by_substring(strings, substring);
    if ~same_strings(result, expected)
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function ok = same_strings(a, b)
    ok = iscell(a) && numel(a) == numel(b);
    if ~ok
        return;
    end
    for k = 1:numel(b)
        x = a{k};
        y = b{k};
        % Empty char arrays of different shapes are the same string
        if ~ischar(x) || numel(x) ~= numel(y) || size(x, 1) > 1 || ~all(x(:) == y(:))
            ok = false;
            return;
        end
    end
end

function s = show_value(v)
    if ischar(v)
        s = ['''', reshape(v, 1, []), ''''];
    elseif iscell(v)
        parts = cell(1, numel(v));
        for k = 1:numel(v)
            parts{k} = show_value(v{k});
        end
        if isempty(parts)
            s = '{}';
        else
            s = ['{', strjoin(parts, ', '), '}'];
        end
    elseif (isnumeric(v) || islogical(v)) && ndims(v) == 2
        s = mat2str(v);
    else
        s = ['<', class(v), '>'];
    end
end
