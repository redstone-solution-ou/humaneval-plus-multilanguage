function check(c, N, expected)
    result = solve(N);
    if ~(ischar(result) && isequal(size(result), size(expected)) && isequal(result, expected))
        if ischar(result)
            shown = ['''' reshape(result, 1, []) ''''];
        elseif isnumeric(result) || islogical(result)
            shown = mat2str(result);
        else
            shown = 'a value';
        end
        error('case %d: solve(%d) returned %s (class %s, size %s), expected ''%s''', ...
            c, N, shown, class(result), mat2str(size(result)), expected);
    end
end
