function check(c, lst, expected)
    result = odd_count(lst);
    if ~same_strings(result, expected)
        error('case %d: got %s, expected %s', c, show(result), show(expected));
    end
end

function ok = same_strings(a, b)
    ok = iscell(a) && numel(a) == numel(b) && (isempty(a) || isvector(a));
    if ~ok
        return;
    end
    for k = 1:numel(b)
        % strcmp also compares the dimensions, so treat all empty chars alike
        same = ischar(a{k}) && (strcmp(a{k}, b{k}) || (isempty(a{k}) && isempty(b{k})));
        if ~same
            ok = false;
            return;
        end
    end
end

function s = show(value)
    if iscell(value)
        parts = cell(1, numel(value));
        for k = 1:numel(value)
            parts{k} = show(value{k});
        end
        s = ['{', strjoin(parts, ', '), '}'];
    elseif ischar(value) && (isrow(value) || isempty(value))
        s = ['''', reshape(value, 1, []), ''''];
    elseif (isnumeric(value) || islogical(value)) && ismatrix(value)
        s = mat2str(value);
    else
        s = ['<', class(value), '>'];
    end
end
