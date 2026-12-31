function check(c, arr, expected)
    result = by_length(arr);
    ok = iscell(result) && numel(result) == numel(expected) ...
        && (isempty(result) || isvector(result));
    if ok
        for k = 1:numel(expected)
            if ~ischar(result{k}) || ~strcmp(result{k}, expected{k})
                ok = false;
                break;
            end
        end
    end
    if ~ok
        error('case %d: by_length returned %s, expected %s', ...
            c, show(result), show(expected));
    end
end

function s = show(value)
    if iscell(value)
        parts = cell(1, numel(value));
        for k = 1:numel(value)
            parts{k} = show(value{k});
        end
        s = ['{', strjoin(parts, ', '), '}'];
    elseif ischar(value)
        s = ['''', reshape(value, 1, []), ''''];
    elseif isnumeric(value) || islogical(value)
        s = mat2str(value);
    else
        s = ['<', class(value), '>'];
    end
end
