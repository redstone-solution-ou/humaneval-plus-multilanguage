module Solution

/// <summary>
/// Returns the derivative of a polynomial, in the same form as the input.
/// The list <c>xs</c> holds the coefficients of the polynomial
/// xs[0] + xs[1] * x + xs[2] * x^2 + ...
/// The derivative of a constant or of an empty polynomial is the empty list.
/// </summary>
/// <example>
/// <code>
/// derivative [3.0; 1.0; 2.0; 4.0; 5.0] // [1.0; 4.0; 12.0; 20.0]
/// derivative [1.0; 2.0; 3.0]           // [2.0; 6.0]
/// </code>
/// </example>
let derivative (xs: float list) : float list =
    match xs with
    | [] -> []
    | _ :: rest -> rest |> List.mapi (fun i coefficient -> float (i + 1) * coefficient)
