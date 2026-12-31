function result = maximum(arr, k)
%MAXIMUM Return the k largest elements of an array in ascending order.
%   result = MAXIMUM(arr, k) takes a row vector arr of integers and a
%   nonnegative integer k, and returns a 1-by-k row vector with the k
%   largest numbers of arr, sorted in ascending order. When k is 0, the
%   result is empty (1-by-0).
%
%   Example 1:
%       maximum([-3, -4, 5], 3)
%       % returns [-4, -3, 5]
%
%   Example 2:
%       maximum([4, -4, 4], 2)
%       % returns [4, 4]
%
%   Example 3:
%       maximum([-3, 2, 1, 2, -1, -2, 1], 1)
%       % returns 2
%
%   Notes:
%       1. The length of arr is in the range [1, 1000].
%       2. The elements of arr are in the range [-1000, 1000].
%       3. 0 <= k <= numel(arr)
    sorted = sort(arr);
    n = numel(sorted);
    result = sorted(n-k+1:n);
end
