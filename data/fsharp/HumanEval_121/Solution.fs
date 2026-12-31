module Solution

/// <summary>
/// Given a non-empty list of integers, returns the sum of all of the odd elements
/// that are in even positions (positions are zero-based).
/// </summary>
/// <example>
/// <code>
/// solution [5L; 8L; 7L; 1L]         // 12L
/// solution [3L; 3L; 3L; 3L; 3L]     // 9L
/// solution [30L; 13L; 24L; 321L]    // 0L
/// </code>
/// </example>
let solution (numbers: int64 list) : int64 =
    numbers
    |> List.indexed
    |> List.sumBy (fun (i, x) -> if i % 2 = 0 && x % 2L <> 0L then x else 0L)
