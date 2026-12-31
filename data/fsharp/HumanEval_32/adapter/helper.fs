// Sums the terms xs[i] * x^i left to right, in doubles.
let evalAt (xs: float list) (x: float) : float =
    xs
    |> List.mapi (fun i coeff -> coeff * Math.Pow(x, float i))
    |> List.fold (fun acc term -> acc + term) 0.0

let check (c: int) (xs: float list) (expected: float) : unit =
    let actual: float = findZero xs
    let value = evalAt xs actual
    let d = 1e-6 * max 1.0 (abs actual)
    let lo = evalAt xs (actual - d)
    let hi = evalAt xs (actual + d)

    // Every comparison is false on NaN, so a NaN never passes.
    let nearZero = abs value <= 1e-4
    let bracketed = lo = 0.0 || hi = 0.0 || (lo < 0.0 && hi > 0.0) || (lo > 0.0 && hi < 0.0)

    if not (nearZero || bracketed) then
        failwithf "case %d: got %.17g, where the value is %.17g and not 0, with no zero within %.17g (expected a zero, for example %.17g)" c actual value d expected
