function check(c, str, expected)
    result = strlen(str);
    if ~(isnumeric(result) && isscalar(result) && isequal(result, expected))
        shown = strtrim(evalc('disp(result)'));
        error('case %d: got %s, expected %d', c, shown, expected);
    end
end
