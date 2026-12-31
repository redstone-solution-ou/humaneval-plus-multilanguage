function check(c, words, expected)
    result = find_max(words);
    ok = ischar(result) && ...
        ((isempty(result) && isempty(expected)) || strcmp(result, expected));
    if ~ok
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function s = show_value(x)
    if ischar(x)
        s = ['''', reshape(x, 1, []), ''''];
    elseif (isnumeric(x) || islogical(x)) && ndims(x) == 2
        s = mat2str(x);
    else
        s = ['a value of class ', class(x)];
    end
end
