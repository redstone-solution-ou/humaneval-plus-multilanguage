function check(c, lst, expected)
    result = double_the_difference(lst);
    if ~((isnumeric(result) || islogical(result)) && isequal(result, expected))
        if (isnumeric(result) || islogical(result)) && ismatrix(result)
            shown = mat2str(double(result), 17);
        else
            shown = ['a value of class ', class(result)];
        end
        error('case %d: got %s, expected %s', c, shown, mat2str(expected, 17));
    end
end
