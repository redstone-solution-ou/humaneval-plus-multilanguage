module Solution

/// <summary>
/// Returns <c>true</c> if all numbers in the list <c>numbers</c> are strictly below <c>threshold</c>.
/// </summary>
/// <example>
/// <code>
/// belowThreshold [1.0; 2.0; 4.0; 10.0] 100.0 // true
/// belowThreshold [1.0; 20.0; 4.0; 10.0] 5.0 // false
/// </code>
/// </example>
let belowThreshold (numbers: float list) (threshold: float) : bool =
    numbers |> List.forall (fun x -> x < threshold)
