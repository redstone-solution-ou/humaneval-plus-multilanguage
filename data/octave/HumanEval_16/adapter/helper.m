function check(c, str, expected)
    result = count_distinct_characters(str);
    if ~((isnumeric(result) || islogical(result)) && isequal(result, expected))
        if isnumeric(result) || islogical(result) || ischar(result)
            shown = mat2str(result);
        else
            shown = ['a value of class ', class(result)];
        end
        error('case %d: got %s, expected %d', c, shown, expected);
    end
end
