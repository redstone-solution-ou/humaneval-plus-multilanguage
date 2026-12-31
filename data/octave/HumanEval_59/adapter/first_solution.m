function p = largest_prime_factor(n)
%LARGEST_PRIME_FACTOR Largest prime factor of an integer.
%   P = LARGEST_PRIME_FACTOR(N) returns the largest prime factor of the
%   integer N. Assume that N > 1 and that N is not a prime.
%
%   Examples:
%       largest_prime_factor(13195)   % returns 29
%       largest_prime_factor(2048)    % returns 2

    p = 1;
    d = 2;
    while d * d <= n
        while mod(n, d) == 0
            p = d;
            n = n / d;
        end
        d = d + 1;
    end
    if n > 1
        % What remains is a prime larger than every factor found so far.
        p = n;
    end
end
