function check(c, s, n, expected)
    result = select_words(s, n);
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
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function text = show_value(x)
    if iscell(x) && isempty(x)
        text = '{}';
    elseif iscellstr(x)
        quoted = cellfun(@(w) ['''' w(:).' ''''], x(:).', 'UniformOutput', false);
        text = ['{' strjoin(quoted, ', ') '}'];
    else
        text = [class(x) ' ' strtrim(evalc('disp(x)'))];
    end
end
