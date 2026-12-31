function check(c, arr, expected)
    result = pluck(arr);
    if ~isnumeric(result)
        if ischar(result)
            shown = ['''', result(:).', ''''];
        else
            shown = ['a value of class ', class(result)];
        end
        error('case %d: got %s, expected %s', c, shown, mat2str(expected));
    end
    % Any empty numeric array matches an empty expected value.
    if ~isequal(result(:), expected(:))
        error('case %d: got %s, expected %s', c, ...
            mat2str(result(:).', 17), mat2str(expected, 17));
    end
end
