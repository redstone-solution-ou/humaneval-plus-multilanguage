function result = rolling_max(numbers)
%ROLLING_MAX Rolling maximum of a sequence of integers.
%   RESULT = ROLLING_MAX(NUMBERS) takes a row vector of integers NUMBERS and
%   returns a row vector RESULT of the same size, where RESULT(k) is the
%   maximum element found in the sequence up to and including position k.
%   If NUMBERS is empty (zeros(1, 0)), RESULT is zeros(1, 0).
%
%   Example:
%       rolling_max([1, 2, 3, 2, 3, 4, 2])
%       % returns [1, 2, 3, 3, 3, 4, 4]

    result = numbers;
    for k = 2:numel(numbers)
        result(k) = max(result(k - 1), numbers(k));
    end
end
