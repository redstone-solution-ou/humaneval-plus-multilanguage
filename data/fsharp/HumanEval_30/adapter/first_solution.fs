module Solution

/// <summary>
/// Returns only the positive numbers of the list, in their original order.
/// </summary>
/// <example>
/// <code>
/// getPositive [-1.0; 2.0; -4.0; 5.0; 6.0]
/// // [2.0; 5.0; 6.0]
/// getPositive [5.0; 3.0; -5.0; 2.0; -3.0; 3.0; 9.0; 0.0; 123.0; 1.0; -10.0]
/// // [5.0; 3.0; 2.0; 3.0; 9.0; 123.0; 1.0]
/// </code>
/// </example>
let getPositive (numbers: float list) : float list =
    numbers |> List.filter (fun x -> x > 0.0)
