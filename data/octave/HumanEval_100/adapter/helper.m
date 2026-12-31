function check(c, n, expected)
    result = make_a_pile(n);
    ok = isnumeric(result) && isreal(result) ...
        && (isequal(size(result), size(expected)) ...
            || (isempty(result) && isempty(expected))) ...
        && isequal(result, expected);
    if ~ok
        if isnumeric(result) || islogical(result) || ischar(result)
            shown = mat2str(result);
        else
            shown = ['a value of class ' class(result)];
        end
        error('case %d: make_a_pile(%s) returned %s, expected %s', ...
            c, mat2str(n), shown, mat2str(expected));
    end
end
