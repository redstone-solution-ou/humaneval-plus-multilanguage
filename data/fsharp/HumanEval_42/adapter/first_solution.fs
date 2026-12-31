module Solution

/// <summary>
/// Returns the list with each element incremented by 1.
/// </summary>
/// <example>
/// <code>
/// incrList [1L; 2L; 3L]
/// // [2L; 3L; 4L]
/// incrList [5L; 3L; 5L; 2L; 3L; 3L; 9L; 0L; 123L]
/// // [6L; 4L; 6L; 3L; 4L; 4L; 10L; 1L; 124L]
/// </code>
/// </example>
let incrList (l: int64 list) : int64 list =
    l |> List.map (fun x -> x + 1L)
