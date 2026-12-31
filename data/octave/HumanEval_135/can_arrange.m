function idx = can_arrange(arr)
%CAN_ARRANGE Largest index of an element that is smaller than its predecessor.
%   idx = CAN_ARRANGE(arr) returns the largest index of an element of the
%   row vector arr which is not greater than or equal to the element
%   immediately preceding it. If no such element exists, idx is -1.
%
%   The returned index is zero-based: the first element of arr has index 0,
%   the second one has index 1, and so on.
%
%   The given array will not contain duplicate values. It may be empty
%   (zeros(1, 0)).
%
%   Examples:
%      can_arrange([1, 2, 4, 3, 5])   % returns 3
%      can_arrange([1, 2, 3])         % returns -1

    % Position k compares arr(k + 1) with arr(k), so k is also the
    % zero-based index of the element arr(k + 1).
    idx = find(arr(2:end) < arr(1:end-1), 1, 'last');
    if isempty(idx)
        idx = -1;
    end
end
