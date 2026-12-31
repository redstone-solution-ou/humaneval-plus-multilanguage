function check(c, lst1, lst2, expected)
    result = exchange(lst1, lst2);
    if ~(ischar(result) && isequal(result, expected))
        if ischar(result)
            shown = ['''' reshape(result, 1, []) ''''];
        elseif isnumeric(result) || islogical(result)
            shown = [class(result) ' ' mat2str(result)];
        else
            shown = ['a value of class ' class(result)];
        end
        error('case %d: got %s, expected ''%s''', c, shown, expected);
    end
end
