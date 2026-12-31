function dxs = derivative(xs)
%DERIVATIVE Differentiate a polynomial given by its coefficients.
%   DXS = DERIVATIVE(XS) takes a row vector XS with the coefficients of a
%   polynomial, in order of increasing powers:
%       xs(1) + xs(2) * x + xs(3) * x^2 + ...
%   and returns the derivative of this polynomial in the same form, as a
%   row vector. The result is empty (1-by-0) when XS has fewer than two
%   coefficients.
%
%   Examples:
%       derivative([3, 1, 2, 4, 5])   % returns [1, 4, 12, 20]
%       derivative([1, 2, 3])         % returns [2, 6]

    dxs = xs(2:end) .* (1:numel(xs) - 1);
end
