function n = smallest_change(arr)
%SMALLEST_CHANGE Minimum number of changes that make a vector palindromic.
%   N = SMALLEST_CHANGE(ARR) returns the minimum number of elements of the
%   row vector of integers ARR that need to be changed to make ARR
%   palindromic. A palindromic vector reads the same backwards and forwards.
%   In one change, you can change one element to any other value.
%   ARR may be empty (zeros(1, 0)).
%
%   Examples:
%       smallest_change([1, 2, 3, 5, 4, 7, 9, 6])   % returns 4
%       smallest_change([1, 2, 3, 4, 3, 2, 2])      % returns 1
%       smallest_change([1, 2, 3, 2, 1])            % returns 0

    half = floor(numel(arr) / 2);
    n = sum(arr(1:half) ~= arr(end:-1:end-half+1));
end
