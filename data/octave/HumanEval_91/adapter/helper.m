function check(c, S, expected)
    result = is_bored(S);
    if ~((isnumeric(result) || islogical(result)) && isequal(result, expected))
        if isnumeric(result) || islogical(result) || ischar(result)
            shown = mat2str(result);
        else
            shown = ['a value of class ', class(result)];
        end
        error('case %d: got %s, expected %s', c, shown, mat2str(expected));
    end
end
