function check(c, paren_string, expected)
    result = separate_paren_groups(paren_string);
    if ~same_strings(result, expected)
        error('case %d: got %s, expected %s', c, show(result), show(expected));
    end
end

function ok = same_strings(result, expected)
    ok = iscell(result) && numel(result) == numel(expected) ...
        && (isempty(result) || isvector(result));
    if ~ok
        return;
    end
    for k = 1:numel(expected)
        r = result{k};
        e = expected{k};
        if ~ischar(r) || numel(r) ~= numel(e)
            ok = false;
            return;
        end
        if ~isempty(e) && ~(size(r, 1) == 1 && strcmp(r, e))
            ok = false;
            return;
        end
    end
end

function text = show(value)
    if iscell(value)
        text = '{';
        for k = 1:numel(value)
            if k > 1
                text = [text, ', '];
            end
            text = [text, show(value{k})];
        end
        text = [text, '}'];
    elseif ischar(value) && (isempty(value) || size(value, 1) == 1)
        text = ['''', value, ''''];
    elseif (ischar(value) || isnumeric(value) || islogical(value)) && ndims(value) == 2
        text = mat2str(value);
    else
        text = ['<', class(value), '>'];
    end
end
