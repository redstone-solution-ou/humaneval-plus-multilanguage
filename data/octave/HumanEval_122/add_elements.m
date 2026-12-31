function total = add_elements(arr, k)
%ADD_ELEMENTS Sum the elements with at most two digits among the first k.
%   total = ADD_ELEMENTS(arr, k) takes a non-empty row vector of integers
%   arr and an integer k, and returns the sum of the elements with at most
%   two digits from the first k elements of arr. A minus sign does not count
%   as a digit. The sum is 0 when no element qualifies.
%
%   Example:
%
%       arr = [111, 21, 3, 4000, 5, 6, 7, 8, 9];
%       add_elements(arr, 4)    % returns 24, the sum of 21 + 3
%
%   Constraints:
%       1. 1 <= numel(arr) <= 100
%       2. 1 <= k <= numel(arr)

    firstK = arr(1:k);
    total = sum(firstK(abs(firstK) <= 99));
end
