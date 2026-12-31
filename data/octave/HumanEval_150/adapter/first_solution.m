function result = x_or_y(n, x, y)
%X_OR_Y Return x if n is a prime number, and y otherwise.
%   RESULT = X_OR_Y(N, X, Y) returns the value of X if the integer N is a
%   prime number, and the value of Y otherwise. N can be zero or negative;
%   such numbers are not prime.
%
%   Examples:
%       x_or_y(7, 34, 12)   % returns 34
%       x_or_y(15, 8, 5)    % returns 5

    % isprime raises an error for negative input, so test n >= 2 first.
    if n >= 2 && isprime(n)
        result = x;
    else
        result = y;
    end
end
