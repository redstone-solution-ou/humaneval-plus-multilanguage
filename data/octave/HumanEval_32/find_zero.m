function x = find_zero(xs)
%FIND_ZERO Find a real zero of a polynomial.
%   X = FIND_ZERO(XS) returns a scalar X such that poly(XS, X) is zero
%   (up to numerical precision). XS is a row vector with the coefficients
%   of the polynomial in ascending order of powers: XS(1) is the constant
%   term and XS(i) is the coefficient of x^(i-1).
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

    % Newton's method from 0: it finds a zero with a small residual.
    dxs = xs(2:end) .* (1:numel(xs) - 1);
    x = 0;
    for iter = 1:1000
        fx = poly(xs, x);
        if abs(fx) < 1e-9
            return;
        end
        dfx = poly(dxs, x);
        if dfx == 0 || ~isfinite(fx) || ~isfinite(dfx)
            break;
        end
        x = x - fx / dfx;
    end
    if isfinite(x) && abs(poly(xs, x)) < 1e-5
        return;
    end

    % Fallback: bisection.
    % Expand the bracket until the polynomial changes sign on it.
    lo = -1;
    hi = 1;
    flo = poly(xs, lo);
    fhi = poly(xs, hi);
    while sign(flo) * sign(fhi) > 0
        lo = lo * 2;
        hi = hi * 2;
        flo = poly(xs, lo);
        fhi = poly(xs, hi);
    end

    % Keep the point with the smallest residual.
    if abs(flo) <= abs(fhi)
        x = lo;
        best = abs(flo);
    else
        x = hi;
        best = abs(fhi);
    end

    % Bisect down to the resolution of doubles.
    while best > 0
        mid = (lo + hi) / 2;
        if mid == lo || mid == hi
            break;
        end
        fmid = poly(xs, mid);
        if abs(fmid) < best
            x = mid;
            best = abs(fmid);
        end
        if sign(fmid) * sign(flo) > 0
            lo = mid;
            flo = fmid;
        else
            hi = mid;
        end
    end
end

function y = poly(xs, x)
%POLY Evaluate the polynomial with coefficients XS at the point X.
%   Returns xs(1) + xs(2) * x + xs(3) * x^2 + ... + xs(n) * x^(n-1).

    y = 0;
    for i = 1:numel(xs)
        y = y + xs(i) * x^(i - 1);
    end
end
