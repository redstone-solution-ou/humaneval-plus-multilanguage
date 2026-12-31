function check(c, word, expected)
    result = get_closest_vowel(word);
    if ischar(result) && isempty(expected)
        ok = isempty(result);
    else
        ok = ischar(result) && isequal(size(result), size(expected)) && all(result == expected);
    end
    if ~ok
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function s = show_value(x)
    if ischar(x) && (isempty(x) || size(x, 1) == 1)
        s = ['''' x(:).' ''''];
    elseif (isnumeric(x) || islogical(x) || ischar(x)) && ndims(x) == 2
        s = [class(x) ' ' mat2str(x)];
    else
        s = ['a value of class ' class(x)];
    end
end
