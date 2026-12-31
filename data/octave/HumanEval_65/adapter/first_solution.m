function result = circular_shift(x, shift)
%CIRCULAR_SHIFT Circular shift the digits of an integer.
%   RESULT = CIRCULAR_SHIFT(X, SHIFT) shifts the decimal digits of the
%   nonnegative integer X right by SHIFT positions, circularly, and returns
%   the result as a character row vector.
%   If SHIFT is greater than the number of digits, the digits are returned
%   reversed.
%
%   X and SHIFT are doubles that hold nonnegative integers.
%
%   Examples:
%       circular_shift(12, 1)   % returns '21'
%       circular_shift(12, 2)   % returns '12'

    digits_x = sprintf('%d', x);
    n = length(digits_x);
    if shift > n
        result = digits_x(n:-1:1);
    else
        k = n - shift;
        result = digits_x([k+1:n, 1:k]);
    end
end
