function check(c, n, expected)
    result = fibfib(n);
    if ~(isnumeric(result) && isequal(result, expected))
        if isnumeric(result) || islogical(result) || ischar(result)
            shown = mat2str(result, 17);
        else
            shown = ['a value of class ', class(result)];
        end
        error('case %d: fibfib(%d) returned %s, expected %s', ...
            c, n, shown, mat2str(expected, 17));
    end
end
