function tf = any_int(x, y, z)
%ANY_INT True if one of three integers is the sum of the other two.
%   TF = ANY_INT(X, Y, Z) takes three numeric scalars. It returns true if
%   all three are integers and one of them is equal to the sum of the other
%   two. It returns false in any other case.
%
%   Each argument is either an int64 or a double. The class of a value
%   decides whether it is an integer: an int64 value is an integer, and a
%   double value is not, even when it has no fractional part (3.0 is not
%   an integer here). The int64 values can be anywhere in the range of
%   int64, and the comparison is on the exact sum, without saturation.
%
%   TF is a logical scalar.
%
%   Examples:
%     any_int(int64(5), int64(2), int64(7))    % returns true
%     any_int(int64(3), int64(2), int64(2))    % returns false
%     any_int(int64(3), int64(-2), int64(1))   % returns true
%     any_int(3.6, -2.2, int64(2))             % returns false
%     any_int(3.0, int64(4), int64(7))         % returns false
    if ~(isinteger(x) && isinteger(y) && isinteger(z))
        tf = false;
        return;
    end
    tf = is_sum(x, y, z) || is_sum(x, z, y) || is_sum(y, z, x);
end

function tf = is_sum(a, b, c)
% True if a + b is exactly c. Integer arithmetic saturates, so the
% subtraction rejects a sum that was clipped to the limits of int64.
    tf = (a + b == c) && (c - b == a);
end
