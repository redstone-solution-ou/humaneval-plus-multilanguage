function tf = pairs_sum_to_zero(v)
%PAIRS_SUM_TO_ZERO  True if two elements of a vector sum to zero.
%   TF = PAIRS_SUM_TO_ZERO(V) takes a row vector V of integers (stored as
%   doubles, possibly empty). It returns logical true if there are two
%   distinct elements in V (elements at two different positions) that sum
%   to zero, and logical false otherwise.
%
%   Examples:
%   >> pairs_sum_to_zero([1, 3, 5, 0])
%   ans = 0
%   >> pairs_sum_to_zero([1, 3, -2, 1])
%   ans = 0
%   >> pairs_sum_to_zero([1, 2, 3, 7])
%   ans = 0
%   >> pairs_sum_to_zero([2, 4, -5, 3, 5, 7])
%   ans = 1
%   >> pairs_sum_to_zero(1)
%   ans = 0
    tf = false;
    for i = 1:numel(v) - 1
        if any(v(i+1:end) == -v(i))
            tf = true;
            return;
        end
    end
end
