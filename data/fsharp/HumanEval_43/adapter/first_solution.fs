module Solution

/// <summary>
/// Takes a list of integers and returns <c>true</c> if two distinct elements
/// of the list (elements at different positions) sum to zero, and
/// <c>false</c> otherwise.
/// </summary>
/// <example>
/// <code>
/// pairsSumToZero [1L; 3L; 5L; 0L]             // false
/// pairsSumToZero [1L; 3L; -2L; 1L]            // false
/// pairsSumToZero [1L; 2L; 3L; 7L]             // false
/// pairsSumToZero [2L; 4L; -5L; 3L; 5L; 7L]    // true
/// pairsSumToZero [1L]                         // false
/// </code>
/// </example>
let pairsSumToZero (numbers: int64 list) : bool =
    let rec loop (seen: Set<int64>) (rest: int64 list) : bool =
        match rest with
        | [] -> false
        // The smallest int64 has no opposite: its negation wraps to itself.
        | x :: xs when x <> System.Int64.MinValue && Set.contains (-x) seen -> true
        | x :: xs -> loop (Set.add x seen) xs

    loop Set.empty numbers
