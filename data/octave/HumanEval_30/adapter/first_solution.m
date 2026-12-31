function positives = get_positive(numbers)
%GET_POSITIVE Return only the positive numbers of a vector.
%   POSITIVES = GET_POSITIVE(NUMBERS) returns a row vector with the elements
%   of the row vector NUMBERS that are greater than zero, in their original
%   order. The result is empty when NUMBERS has no positive element.
%
%   Examples:
%     get_positive([-1, 2, -4, 5, 6])
%     % returns [2, 5, 6]
%
%     get_positive([5, 3, -5, 2, -3, 3, 9, 0, 123, 1, -10])
%     % returns [5, 3, 2, 3, 9, 123, 1]
    positives = numbers(numbers > 0);
end
