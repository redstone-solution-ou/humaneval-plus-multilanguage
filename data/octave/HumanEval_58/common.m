function result = common(l1, l2)
%COMMON Sorted unique common elements of two vectors.
%   RESULT = COMMON(L1, L2) returns a row vector with the unique elements
%   that are in both row vectors L1 and L2, sorted in ascending order.
%   RESULT is empty when L1 and L2 have no common element.
%
%   Examples:
%      common([1, 4, 3, 34, 653, 2, 5], [5, 7, 1, 5, 9, 653, 121])
%      % returns [1, 5, 653]
%
%      common([5, 3, 2, 8], [3, 2])
%      % returns [2, 3]

    result = reshape(intersect(l1, l2), 1, []);
end
