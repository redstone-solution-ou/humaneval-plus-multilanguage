function check(c, text, expected)
    result = remove_vowels(text);
    % Empty char arrays are equal whatever their dimensions (0x0 or 1x0).
    ok = ischar(result) && (isequal(result, expected) || ...
        (isempty(result) && isempty(expected)));
    if ~ok
        if ischar(result)
            shown = ['''', result(:).', ''''];
        else
            shown = ['a value of class ', class(result)];
        end
        error('case %d: got %s (size %s), expected ''%s''', ...
            c, shown, mat2str(size(result)), expected);
    end
end
