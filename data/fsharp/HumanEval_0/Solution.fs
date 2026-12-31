module Solution

/// <summary>
/// Checks whether any two numbers in the given list are closer to each other
/// than the given threshold.
/// </summary>
/// <example>
/// <code>
/// hasCloseElements [1.0; 2.0; 3.0] 0.5 // false
/// hasCloseElements [1.0; 2.8; 3.0; 4.0; 5.0; 2.0] 0.3 // true
/// </code>
/// </example>
let hasCloseElements (numbers: float list) (threshold: float) : bool =
    numbers
    |> List.sort
    |> List.pairwise
    |> List.exists (fun (a, b) -> b - a < threshold)
