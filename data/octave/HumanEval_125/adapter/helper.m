function check(c, txt, expected)
    result = split_words(txt);
    if ~same_value(result, expected)
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function ok = same_value(result, expected)
    if iscell(expected)
        ok = iscell(result) && numel(result) == numel(expected) ...
            && (isempty(result) || isvector(result));
        if ~ok
            return;
        end
        for k = 1:numel(expected)
            if ~same_text(result{k}, expected{k})
                ok = false;
                return;
            end
        end
    else
        ok = isnumeric(result) && isscalar(result) && result == expected;
    end
end

function ok = same_text(a, b)
    ok = ischar(a) && ((isempty(a) && isempty(b)) || strcmp(a, b));
end

function s = show_value(v)
    if iscell(v)
        parts = cell(1, numel(v));
        for k = 1:numel(v)
            parts{k} = show_value(v{k});
        end
        s = ['{', strjoin(parts, ', '), '}'];
    elseif ischar(v) && (isempty(v) || size(v, 1) == 1)
        s = ['''', v, ''''];
    elseif (isnumeric(v) || islogical(v)) && ndims(v) == 2
        s = mat2str(v);
    else
        s = ['a value of class ', class(v)];
    end
end
