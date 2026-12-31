module Solution

open System

/// Evaluates the polynomial with coefficients xs at the point x.
/// Returns xs[0] + xs[1] * x + xs[2] * x^2 + ... + xs[n] * x^n.
let poly (xs: float list) (x: float) : float =
    xs
    |> List.mapi (fun i coeff -> coeff * Math.Pow(x, float i))
    |> List.sum

/// Doubles the interval [-bound, bound] until the polynomial changes sign on it.
let rec private findBound (xs: float list) (bound: float) : float =
    if sign (poly xs -bound) * sign (poly xs bound) > 0 then
        findBound xs (bound * 2.0)
    else
        bound

/// Bisects [lo, hi] until no double lies strictly between the two ends.
let rec private bisect (xs: float list) (lo: float) (hi: float) : float =
    let mid = (lo + hi) / 2.0

    if mid <= lo || mid >= hi then
        List.minBy (fun x -> abs (poly xs x)) [ lo; hi ]
    else
        let signMid = sign (poly xs mid)

        if signMid = 0 then mid
        elif signMid * sign (poly xs lo) > 0 then bisect xs mid hi
        else bisect xs lo mid

/// xs are the coefficients of a polynomial, from the constant term upwards.
/// findZero finds x such that poly xs x = 0.
/// findZero returns only one zero point, even if there are many.
/// Moreover, findZero only takes a list xs that has an even number of coefficients
/// and a non-zero last (highest-degree) coefficient, as this guarantees a solution.
///
/// Examples:
///
/// Math.Round(findZero [1.0; 2.0], 2) // f(x) = 1 + 2x
/// // -0.5
///
/// Math.Round(findZero [-6.0; 11.0; -6.0; 1.0], 2) // (x - 1) * (x - 2) * (x - 3) = -6 + 11x - 6x^2 + x^3
/// // 1.0
let findZero (xs: float list) : float =
    let bound = findBound xs 1.0
    bisect xs (-bound) bound
