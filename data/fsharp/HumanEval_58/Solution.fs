module Solution

/// <summary>
/// Returns the sorted, distinct elements that the two lists have in common.
/// </summary>
/// <example>
/// <code>
/// common [1L; 4L; 3L; 34L; 653L; 2L; 5L] [5L; 7L; 1L; 5L; 9L; 653L; 121L] // [1L; 5L; 653L]
/// common [5L; 3L; 2L; 8L] [3L; 2L] // [2L; 3L]
/// </code>
/// </example>
let common (l1: int64 list) (l2: int64 list) : int64 list =
    Set.intersect (Set.ofList l1) (Set.ofList l2) |> Set.toList
