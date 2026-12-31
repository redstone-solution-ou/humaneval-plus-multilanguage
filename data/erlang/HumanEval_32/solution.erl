-module(solution).
-export([find_zero/1, poly/2]).

-doc """
Evaluates the polynomial with coefficients `Xs` at the point `X`.

Returns `X0 + X1 * X + X2 * X^2 + ... + Xn * X^n` for `Xs = [X0, X1, X2, ..., Xn]`.
""".
-spec poly(Xs :: [integer()], X :: number()) -> number().
poly(Xs, X) ->
    lists:sum([Coeff * math:pow(X, I) || {I, Coeff} <- lists:enumerate(0, Xs)]).

-doc """
Finds a zero of a polynomial.

`Xs` are the coefficients of the polynomial, from the constant term up.
`find_zero/1` returns an `X` such that `poly(Xs, X)` is 0 (within a small
numerical error). It returns only one zero, even if there are many.

`Xs` always has an even number of coefficients, and its last coefficient
(the one of the highest power) is not zero, which guarantees that a zero exists.

Examples:

```
%% f(x) = 1 + 2x
1> round(solution:find_zero([1, 2]) * 100) / 100.
-0.5
%% (x - 1) * (x - 2) * (x - 3) = -6 + 11x - 6x^2 + x^3
2> round(solution:find_zero([-6, 11, -6, 1]) * 100) / 100.
1.0
```
""".
-spec find_zero(Xs :: [integer()]) -> float().
find_zero(Xs) ->
    %% Newton's method from 0, with the derivative polynomial.
    [_ | Tail] = Xs,
    Dxs = [Coeff * I || {I, Coeff} <- lists:enumerate(1, Tail)],
    newton(Xs, Dxs, 0.0, 1000).

newton(_Xs, _Dxs, X, 0) ->
    X;
newton(Xs, Dxs, X, N) ->
    Fx = poly(Xs, X),
    case abs(Fx) < 1.0e-5 of
        true -> X;
        false -> newton(Xs, Dxs, X - Fx / poly(Dxs, X), N - 1)
    end.
