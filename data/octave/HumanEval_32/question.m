function x = find_zero(xs)
%FIND_ZERO Find a zero of a polynomial.
%   X = FIND_ZERO(XS) returns a scalar X such that poly(XS, X) = 0.
%   XS is a row vector with the coefficients of the polynomial in
%   ascending order of powers: XS(1) is the constant term and XS(i) is
%   the coefficient of x^(i-1).
%
%   FIND_ZERO returns only one zero, even if there are many.
%   Moreover, XS always has an even number of coefficients, and its last
%   coefficient (the one of the highest power) is nonzero, as this
%   guarantees a solution.
%
%   Examples:
%     >> round(100 * find_zero([1, 2])) / 100          % f(x) = 1 + 2x
%     ans = -0.5000
%     % (x - 1) * (x - 2) * (x - 3) = -6 + 11x - 6x^2 + x^3
%     >> round(100 * find_zero([-6, 11, -6, 1])) / 100
%     ans = 1

    error('not implemented');
end

function y = poly(xs, x)
%POLY Evaluate the polynomial with coefficients XS at the point X.
%   Returns xs(1) + xs(2) * x + xs(3) * x^2 + ... + xs(n) * x^(n-1).

    y = 0;
    for i = 1:numel(xs)
        y = y + xs(i) * x^(i - 1);
    end
end
