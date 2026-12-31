function check(c, num, expected)
    result = hex_key(num);
    if ~((isnumeric(result) || islogical(result)) && isequal(result, expected))
        shown = strtrim(evalc('disp(result)'));
        error('case %d: hex_key returned %s, expected %d', c, shown, expected);
    end
end
