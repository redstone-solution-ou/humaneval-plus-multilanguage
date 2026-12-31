function check(c, numbers, expected)
    result = remove_duplicates(numbers);
    if isempty(expected)
        ok = isnumeric(result) && isempty(result);
    else
        ok = isnumeric(result) && isequal(result, expected);
    end
    if ~ok
        if isnumeric(result) || islogical(result) || ischar(result)
            shown = mat2str(result);
        else
            shown = ['a value of class ', class(result)];
        end
        error('case %d: got %s, expected %s', c, shown, mat2str(expected));
    end
end
