module Solution

open System

/// Evaluates the polynomial with coefficients xs at the point x.
/// Returns xs[0] + xs[1] * x + xs[2] * x^2 + ... + xs[n] * x^n.
let poly (xs: float list) (x: float) : float =
    xs
    |> List.mapi (fun i coeff -> coeff * Math.Pow(x, float i))
    |> List.sum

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
    // Newton's method from 0: it converges to a zero near the origin, where the
    // polynomial can be evaluated accurately.
    let dxs = xs |> List.mapi (fun i coeff -> coeff * float i) |> List.tail

    let rec loop (x: float) (steps: int) : float =
        let fx = poly xs x

        if steps = 0 || abs fx < 1e-5 then x
        else loop (x - fx / poly dxs x) (steps - 1)

    loop 0.0 1000
