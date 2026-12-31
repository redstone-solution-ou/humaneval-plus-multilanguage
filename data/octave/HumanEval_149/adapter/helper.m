function check(c, lst, expected)
    result = sorted_list_sum(lst);
    ok = iscell(result) && numel(result) == numel(expected);
    if ok
        for k = 1:numel(expected)
            if ~same_text(result{k}, expected{k})
                ok = false;
                break;
            end
        end
    end
    if ~ok
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function tf = same_text(a, b)
    % Empty strings are equal whatever their size (0x0 or 1x0).
    tf = ischar(a) && (isempty(a) || size(a, 1) == 1) && ...
        numel(a) == numel(b) && all(double(a(:)) == double(b(:)));
end

function text = show_value(value)
    if ischar(value)
        text = ['''' reshape(value, 1, []) ''''];
    elseif iscell(value)
        text = '{';
        for k = 1:numel(value)
            if k > 1
                text = [text ', '];
            end
            text = [text show_value(value{k})];
        end
        text = [text '}'];
    elseif (isnumeric(value) || islogical(value)) && ndims(value) == 2
        text = mat2str(value);
    else
        text = ['<' class(value) '>'];
    end
end
