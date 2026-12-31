function check(c, game, guess, expected)
    result = compare(game, guess);
    if isempty(expected)
        ok = isnumeric(result) && isempty(result);
    else
        ok = isnumeric(result) && isequal(result, expected);
    end
    if ~ok
        if isnumeric(result) || islogical(result) || ischar(result)
            shown = mat2str(result);
        else
            shown = ['a value of class ' class(result)];
        end
        error('case %d: compare returned %s, expected %s', c, shown, mat2str(expected));
    end
end
