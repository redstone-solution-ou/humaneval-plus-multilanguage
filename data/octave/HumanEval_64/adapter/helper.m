function check(c, s, expected)
    result = vowels_count(s);
    if ~((isnumeric(result) || islogical(result)) && isequal(result, expected))
        if isnumeric(result) || islogical(result)
            shown = ['[', strtrim(sprintf('%.17g ', double(result(:)))), ']'];
        else
            shown = ['a value of class ', class(result)];
        end
        error('case %d: got %s, expected %d', c, shown, expected);
    end
end
