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
    {Lo, Hi} = bracket(Xs, -1.0, 1.0),
    bisect(Xs, Lo, Hi).

%% Widens the interval until the polynomial changes sign on it.
bracket(Xs, Lo, Hi) ->
    case same_sign(poly(Xs, Lo), poly(Xs, Hi)) of
        true -> bracket(Xs, Lo * 2.0, Hi * 2.0);
        false -> {Lo, Hi}
    end.

%% Halves the interval until no double lies strictly between its bounds.
bisect(Xs, Lo, Hi) ->
    Mid = (Lo + Hi) / 2.0,
    if
        Mid =< Lo; Mid >= Hi ->
            closest(Xs, Lo, Hi);
        true ->
            PMid = poly(Xs, Mid),
            case PMid == 0 of
                true ->
                    Mid;
                false ->
                    case same_sign(PMid, poly(Xs, Lo)) of
                        true -> bisect(Xs, Mid, Hi);
                        false -> bisect(Xs, Lo, Mid)
                    end
            end
    end.

closest(Xs, Lo, Hi) ->
    case abs(poly(Xs, Lo)) =< abs(poly(Xs, Hi)) of
        true -> Lo;
        false -> Hi
    end.

same_sign(A, B) ->
    (A > 0 andalso B > 0) orelse (A < 0 andalso B < 0).
