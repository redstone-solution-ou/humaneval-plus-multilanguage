function check(c, sentence, expected)
    result = words_in_sentence(sentence);
    ok = ischar(result) && ...
        ((isempty(result) && isempty(expected)) || strcmp(result, expected));
    if ~ok
        error('case %d: got %s, expected %s', c, show_value(result), show_value(expected));
    end
end

function text = show_value(value)
    if ischar(value) && (isempty(value) || isrow(value))
        text = ['''', reshape(value, 1, []), ''''];
    elseif (isnumeric(value) || islogical(value)) && ndims(value) == 2
        text = mat2str(value);
    else
        text = sprintf('a value of class %s', class(value));
    end
end
