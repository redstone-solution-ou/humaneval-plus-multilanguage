function check(c, s, expected)
    result = is_happy(s);
    if ~isequal(result, expected)
        shown = strtrim(evalc('disp(result)'));
        error('case %d: got %s, expected %s', c, shown, mat2str(expected));
    end
end
