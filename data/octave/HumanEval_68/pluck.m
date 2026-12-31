function result = pluck(arr)
%PLUCK Pluck the node with the smallest even value.
%   RESULT = PLUCK(ARR) takes a row vector ARR that represents a branch of
%   a tree with non-negative integer nodes, plucks one of the nodes and
%   returns it.
%
%   The plucked node is the node with the smallest even value. If multiple
%   nodes with the same smallest even value are found, it is the one that
%   has the smallest index.
%
%   RESULT is the row vector [smallest_value, index], where index is the
%   ZERO-BASED position of the node in ARR (the first node has index 0).
%   If there are no even values or ARR is empty, RESULT is [].
%
%   Example 1:
%       pluck([4, 2, 3])
%       % returns [2, 1]
%       % 2 is the smallest even value, and its zero-based index is 1.
%
%   Example 2:
%       pluck([1, 2, 3])
%       % returns [2, 1]
%       % 2 is the smallest even value, and its zero-based index is 1.
%
%   Example 3:
%       pluck([])
%       % returns []
%
%   Example 4:
%       pluck([5, 0, 3, 0, 4, 2])
%       % returns [0, 1]
%       % 0 is the smallest even value, but there are two zeros, so we
%       % choose the first zero, which has the smallest index.
%
%   Constraints:
%       * 0 <= numel(arr) <= 10000
%       * 0 <= arr(i), and each arr(i) is an integer stored as a double
    evenPositions = find(mod(arr, 2) == 0);
    if isempty(evenPositions)
        result = [];
        return;
    end
    % min returns the first position among equal minima.
    [value, k] = min(arr(evenPositions));
    result = [value, evenPositions(k) - 1];
end
