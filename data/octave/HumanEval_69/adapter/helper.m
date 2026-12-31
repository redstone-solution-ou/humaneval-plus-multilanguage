function check(c, lst, expected)
    result = search(lst);
    if ~((isnumeric(result) || islogical(result)) && isscalar(result) && result == expected)
        if isnumeric(result) || islogical(result) || ischar(result)
            shown = mat2str(result);
        else
            shown = ['a value of class ', class(result)];
        end
        error('case %d: search returned %s, expected %s', c, shown, mat2str(expected));
    end
end
