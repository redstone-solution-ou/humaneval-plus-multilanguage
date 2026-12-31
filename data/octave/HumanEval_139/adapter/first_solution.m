function result = special_factorial(n)
%SPECIAL_FACTORIAL Brazilian factorial of a positive integer.
%   RESULT = SPECIAL_FACTORIAL(N) returns the Brazilian factorial of the
%   integer N, which is defined as:
%
%       brazilian_factorial(n) = n! * (n-1)! * (n-2)! * ... * 1!
%
%   where n > 0.
%
%   N is a double that holds a positive integer. RESULT is a double that
%   holds the special factorial of this integer. RESULT must be exact
%   whenever it is at most flintmax (2^53).
%
%   Example:
%       special_factorial(4)
%       ans = 288

    % cumprod(1:n) is the row [1!, 2!, ..., n!].
    result = prod(cumprod(1:n));
end
