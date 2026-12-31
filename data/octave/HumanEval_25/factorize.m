function factors = factorize(n)
%FACTORIZE Prime factors of an integer, from smallest to largest.
%   FACTORS = FACTORIZE(N) returns a row vector with the prime factors of the
%   integer N in ascending order. Each factor is listed as many times as it
%   appears in the factorization, so N is equal to prod(FACTORS).
%
%   N is a double that holds an integer, and FACTORS is a row vector of
%   doubles.
%
%   Examples:
%       factorize(8)     % returns [2, 2, 2]
%       factorize(25)    % returns [5, 5]
%       factorize(70)    % returns [2, 5, 7]

    factors = zeros(1, 0);
    d = 2;
    while d * d <= n
        while mod(n, d) == 0
            factors(end + 1) = d;
            n = n / d;
        end
        if d == 2
            d = 3;
        else
            d = d + 2;
        end
    end
    if n > 1
        factors(end + 1) = n;
    end
end
