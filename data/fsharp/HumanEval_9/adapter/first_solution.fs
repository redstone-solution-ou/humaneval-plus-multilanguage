module Solution

/// <summary>
/// From a given list of integers, generates the list of the rolling maximum:
/// each item of the result is the largest element found up to that position
/// in the sequence.
/// </summary>
/// <example>
/// <code>
/// rollingMax [1L; 2L; 3L; 2L; 3L; 4L; 2L] // [1L; 2L; 3L; 3L; 3L; 4L; 4L]
/// </code>
/// </example>
let rollingMax (numbers: int64 list) : int64 list =
    match numbers with
    | [] -> []
    | first :: rest -> List.scan max first rest
