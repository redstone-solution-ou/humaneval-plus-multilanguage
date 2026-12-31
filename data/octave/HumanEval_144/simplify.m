function result = simplify(x, n)
%SIMPLIFY Check whether the product of two fractions is a whole number.
%   RESULT = SIMPLIFY(X, N) simplifies the expression x * n. It returns true
%   if x * n evaluates to a whole number and false otherwise. Both X and N
%   are char row vectors that represent a fraction, in the format
%   '<numerator>/<denominator>', where both the numerator and the denominator
%   are positive whole numbers.
%
%   You can assume that X and N are valid fractions, and that they do not
%   have zero as denominator.
%
%   Examples:
%       simplify('1/5', '5/1')    % returns true
%       simplify('1/6', '2/1')    % returns false
%       simplify('7/10', '10/2')  % returns false
    [a, b] = parse_fraction(x);
    [c, d] = parse_fraction(n);
    % Cancel the common factors instead of multiplying, to avoid overflow.
    [a, b] = cancel(a, b);
    [c, d] = cancel(c, d);
    [~, d] = cancel(a, d);
    [~, b] = cancel(c, b);
    result = (b == 1) && (d == 1);
end

function [num, den] = parse_fraction(s)
    parts = strsplit(s, '/');
    num = parse_whole(parts{1});
    den = parse_whole(parts{2});
end

function value = parse_whole(s)
    % Accumulate in uint64, because a double is exact up to 2^53 only.
    digits = uint64(s - '0');
    value = uint64(0);
    for k = 1:numel(digits)
        value = value * uint64(10) + digits(k);
    end
end

function [p, q] = cancel(p, q)
    g = gcd(p, q);
    p = p / g;
    q = q / g;
end
