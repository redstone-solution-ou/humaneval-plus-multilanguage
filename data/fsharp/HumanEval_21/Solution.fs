module Solution

/// <summary>
/// Given a list of numbers (of at least two elements), applies a linear transform to that list,
/// such that the smallest number becomes 0 and the largest becomes 1.
/// </summary>
/// <example>
/// <code>
/// rescaleToUnit [1.0; 2.0; 3.0; 4.0; 5.0] // [0.0; 0.25; 0.5; 0.75; 1.0]
/// </code>
/// </example>
let rescaleToUnit (numbers: float list) : float list =
    let smallest = List.min numbers
    let largest = List.max numbers
    let range = largest - smallest
    numbers |> List.map (fun x -> (x - smallest) / range)
