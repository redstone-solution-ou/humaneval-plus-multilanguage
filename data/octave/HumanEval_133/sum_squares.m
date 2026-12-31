function total = sum_squares(lst)
%SUM_SQUARES Sum of the squares of the rounded-up elements of a vector.
%   total = SUM_SQUARES(lst) rounds each element of the numeric row vector
%   lst up to the nearest integer (ceiling), and returns the sum of the
%   squares of the rounded elements. The result is 0 for an empty vector.
%
%   Examples:
%     sum_squares([1, 2, 3])      % returns 14
%     sum_squares([1, 4, 9])      % returns 98
%     sum_squares([1, 3, 5, 7])   % returns 84
%     sum_squares([1.4, 4.2, 0])  % returns 29
%     sum_squares([-2.4, 1, 1])   % returns 6
    total = sum(ceil(lst(:)) .^ 2);
end
