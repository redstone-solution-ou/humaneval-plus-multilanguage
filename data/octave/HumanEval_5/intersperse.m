function result = intersperse(numbers, delimiter)
%INTERSPERSE Insert a number between consecutive elements of a vector.
%   RESULT = INTERSPERSE(NUMBERS, DELIMITER) returns a row vector with the
%   elements of the row vector NUMBERS, in the same order, and the number
%   DELIMITER between every two consecutive elements. When NUMBERS is empty,
%   RESULT is zeros(1, 0).
%
%   Examples:
%      intersperse(zeros(1, 0), 4)   % returns zeros(1, 0)
%      intersperse([1, 2, 3], 4)     % returns [1, 4, 2, 4, 3]

    n = numel(numbers);
    if n == 0
        result = zeros(1, 0);
        return;
    end
    result = repmat(delimiter, 1, 2 * n - 1);
    result(1:2:end) = numbers;
end
