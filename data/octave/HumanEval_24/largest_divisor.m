function d = largest_divisor(n)
%LARGEST_DIVISOR Largest proper divisor of a number.
%   D = LARGEST_DIVISOR(N) returns the largest integer D, smaller than N,
%   that divides the integer N evenly (N >= 2).
%
%   Example:
%       largest_divisor(15)   % returns 5

    % The largest proper divisor is n divided by its smallest prime factor.
    d = 1;
    p = 2;
    while p * p <= n
        if mod(n, p) == 0
            d = n / p;
            return;
        end
        p = p + 1;
    end
end
