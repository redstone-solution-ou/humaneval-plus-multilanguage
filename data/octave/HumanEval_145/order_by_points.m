function sorted = order_by_points(nums)
%ORDER_BY_POINTS Sort integers by the sum of their digits.
%   SORTED = ORDER_BY_POINTS(NUMS) returns the integers of the row vector
%   NUMS, sorted in ascending order according to the sum of their digits.
%   For a negative number, the first digit counts as negative: the sum of
%   the digits of -12 is -1 + 2 = 1.
%
%   Note: if several items have the same sum of their digits, they are
%   ordered by their index in the original vector.
%
%   NUMS is a row vector of doubles that hold integers. It can be empty,
%   and then the result is empty too.
%
%   For example:
%       order_by_points([1, 11, -1, -11, -12])   % returns [-1, -11, 1, -12, 11]
%       order_by_points([])                      % returns []

    if isempty(nums)
        sorted = zeros(1, 0);
        return;
    end

    points = zeros(size(nums));
    for k = 1:numel(nums)
        points(k) = digit_sum(nums(k));
    end

    % sort is stable: equal sums keep their original order.
    [~, order] = sort(points);
    sorted = nums(order);
end

function total = digit_sum(n)
%DIGIT_SUM Sum of the digits of N, with a negative first digit if N < 0.
    digits = sprintf('%d', abs(n)) - '0';
    if n < 0
        digits(1) = -digits(1);
    end
    total = sum(digits);
end
