function check(c, numbers, expected)
    result = sort_numbers(numbers);
    if ischar(result)
        ok = (isempty(result) && isempty(expected)) || isequal(result, expected);
        shown = ['''' reshape(result, 1, []) ''''];
    else
        ok = false;
        shown = sprintf('(%s) %s', class(result), strtrim(evalc('disp(result)')));
    end
    if ~ok
        error('case %d: got %s, expected ''%s''', c, shown, expected);
    end
end
