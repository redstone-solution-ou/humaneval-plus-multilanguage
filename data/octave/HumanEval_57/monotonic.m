function tf = monotonic(l)
%MONOTONIC True if the elements of a vector are monotonic.
%   TF = MONOTONIC(L) returns true if the elements of the numeric row
%   vector L are monotonically increasing or decreasing, and false
%   otherwise. TF is a logical scalar.
%
%   Examples:
%      monotonic([1, 2, 4, 20])    % returns true
%      monotonic([1, 20, 4, 10])   % returns false
%      monotonic([4, 1, 0, -10])   % returns true

    a = l(1:end-1);
    b = l(2:end);
    tf = all(a <= b) || all(a >= b);
end
