function check(c, s, expected)
    result = count_upper(s);
    if ~((isnumeric(result) || islogical(result)) && isequal(result, expected))
        shown = strtrim(evalc('disp(result)'));
        error('case %d: got %s, expected %d', c, shown, expected);
    end
end
