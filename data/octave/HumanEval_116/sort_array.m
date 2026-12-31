function result = sort_array(arr)
%SORT_ARRAY Sort integers by the number of ones in their binary representation.
%   RESULT = SORT_ARRAY(ARR) sorts the row vector of integers ARR in
%   ascending order of the number of ones in the binary representation of
%   each element. Elements with the same number of ones are sorted by their
%   decimal value, in ascending order.
%
%   For a negative integer, count the ones in the binary representation of
%   its absolute value. RESULT is a row vector with the same elements as
%   ARR. If ARR is empty, RESULT is empty.
%
%   Examples:
%      sort_array([1, 5, 2, 3, 4])        % returns [1, 2, 4, 3, 5]
%      sort_array([-2, -3, -4, -5, -6])   % returns [-4, -2, -6, -5, -3]
%      sort_array([1, 0, 2, 3, 4])        % returns [0, 1, 2, 4, 3]
    sorted = sort(arr);
    % sort is stable, so equal counts keep the order by value.
    [~, order] = sort(count_ones(sorted));
    result = sorted(order);
end

function counts = count_ones(values)
%COUNT_ONES Number of ones in the binary representation of abs(values).
    counts = zeros(size(values));
    remaining = abs(values);
    while any(remaining > 0)
        counts = counts + mod(remaining, 2);
        remaining = floor(remaining / 2);
    end
end
