module Solution

/// <summary>
/// For a given list of input numbers, calculates the Mean Absolute Deviation
/// around the mean of this dataset.
/// Mean Absolute Deviation is the average absolute difference between each
/// element and a centerpoint (the mean in this case):
/// MAD = average | x - x_mean |
/// </summary>
/// <example>
/// <code>
/// meanAbsoluteDeviation [ 1.0; 2.0; 3.0; 4.0 ] // 1.0
/// </code>
/// </example>
let meanAbsoluteDeviation (numbers: float list) : float =
    let mean = List.average numbers
    numbers |> List.averageBy (fun x -> abs (x - mean))
