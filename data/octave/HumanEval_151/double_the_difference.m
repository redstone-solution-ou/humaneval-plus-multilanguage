function total = double_the_difference(lst)
%DOUBLE_THE_DIFFERENCE Sum of the squares of the odd numbers in a vector.
%   total = DOUBLE_THE_DIFFERENCE(lst) returns the sum of the squares of the
%   numbers in the row vector lst that are odd. Numbers that are negative or
%   not integers are ignored.
%
%   If lst is empty, total is 0.
%
%   Examples:
%      double_the_difference([1, 3, 2, 0])   % returns 1 + 9 + 0 + 0 = 10
%      double_the_difference([-1, -2, 0])    % returns 0
%      double_the_difference([9, -2])        % returns 81
%      double_the_difference([0])            % returns 0

    % mod(x, 2) is exactly 1 only for odd integers.
    isOdd = lst > 0 & mod(lst, 2) == 1;
    total = sum(lst(isOdd) .^ 2);
end
