module Solution

/// <summary>
/// Given a non-empty list of integers, returns the sum of the even elements
/// that are at odd (zero-based) indices.
/// </summary>
/// <example>
/// <code>
/// addEvenAtOddIndices [4L; 2L; 6L; 7L] // 2L
/// </code>
/// </example>
let addEvenAtOddIndices (numbers: int64 list) : int64 =
    numbers
    |> List.indexed
    |> List.sumBy (fun (i, x) -> if i % 2 = 1 && x % 2L = 0L then x else 0L)
