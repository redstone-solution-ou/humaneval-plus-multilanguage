function check(c, numbers, expected)
    result = rescale_to_unit(numbers);
    if ~(isnumeric(result) || islogical(result)) || ~isreal(result)
        error('case %d: got a value of class %s, expected %s', ...
            c, class(result), mat2str(expected, 17));
    end
    actual = double(result);
    same_size = isequal(size(actual), size(expected)) ...
        || (isempty(actual) && isempty(expected));
    if ~same_size || ~all(abs(actual(:) - expected(:)) <= 1e-06 + 1e-7 * abs(expected(:)))
        if ndims(actual) > 2
            shown = sprintf('an array with %d dimensions', ndims(actual));
        else
            shown = mat2str(actual, 17);
        end
        error('case %d: got %s, expected %s', c, shown, mat2str(expected, 17));
    end
end
