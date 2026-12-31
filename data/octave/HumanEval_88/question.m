function sorted = sort_array(array)
%SORT_ARRAY Sort a row vector in an order set by its first and last elements.
%   sorted = SORT_ARRAY(array) returns a sorted copy of array, a row vector
%   of non-negative integers (stored as doubles). The order is ascending if
%   the sum of the first and the last elements of array is odd, and
%   descending if that sum is even. If array is empty, sorted is empty.
%
%   Note:
%   * The given array is not changed.
%
%   Examples:
%     sort_array([])                     % returns []
%     sort_array(5)                      % returns 5
%     sort_array([2, 4, 3, 0, 1, 5])     % returns [0, 1, 2, 3, 4, 5]
%     sort_array([2, 4, 3, 0, 1, 5, 6])  % returns [6, 5, 4, 3, 2, 1, 0]
    error('not implemented');
end
