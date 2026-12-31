module Solution

/// <summary>
/// You are given a list of numbers.
/// Round each element of the list up to the nearest integer (ceiling) first,
/// then return the sum of the squares of the rounded numbers.
/// </summary>
/// <example>
/// <code>
/// sumSquares [1.0; 2.0; 3.0] = 14L
/// sumSquares [1.0; 4.0; 9.0] = 98L
/// sumSquares [1.0; 3.0; 5.0; 7.0] = 84L
/// sumSquares [1.4; 4.2; 0.0] = 29L
/// sumSquares [-2.4; 1.0; 1.0] = 6L
/// </code>
/// </example>
let sumSquares (lst: float list) : int64 =
    lst
    |> List.sumBy (fun x ->
        let n = int64 (ceil x)
        n * n)
