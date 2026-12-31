module Solution

/// <summary>
/// From a supplied list of numbers (of length at least two), selects the two that are
/// the closest to each other and returns them in order (smaller number, larger number).
/// </summary>
/// <example>
/// <code>
/// findClosestElements [1.0; 2.0; 3.0; 4.0; 5.0; 2.2] // (2.0, 2.2)
/// findClosestElements [1.0; 2.0; 3.0; 4.0; 5.0; 2.0] // (2.0, 2.0)
/// </code>
/// </example>
let findClosestElements (numbers: float list) : float * float =
    numbers
    |> List.sort
    |> List.pairwise
    |> List.minBy (fun (smaller, larger) -> larger - smaller)
