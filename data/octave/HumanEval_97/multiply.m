function result = multiply(a, b)
%MULTIPLY Product of the unit digits of two integers.
%   RESULT = MULTIPLY(A, B) takes two integers A and B (integer-valued
%   double scalars) and returns the product of their unit digits. The sign
%   of an integer does not affect its unit digit.
%
%   Assume the input is always valid.
%
%   Examples:
%       multiply(148, 412)     % returns 16
%       multiply(19, 28)       % returns 72
%       multiply(2020, 1851)   % returns 0
%       multiply(14, -15)      % returns 20

    result = mod(abs(a), 10) * mod(abs(b), 10);
end
