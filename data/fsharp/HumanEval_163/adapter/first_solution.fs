module Solution

/// <summary>
/// Given two positive integers <paramref name="a"/> and <paramref name="b"/>, returns the
/// even digits between <c>a</c> and <c>b</c> (both inclusive), in ascending order.
/// The bounds can be given in either order.
/// </summary>
/// <example>
/// <code>
/// generateIntegers 2L 8L   // [2L; 4L; 6L; 8L]
/// generateIntegers 8L 2L   // [2L; 4L; 6L; 8L]
/// generateIntegers 10L 14L // []
/// </code>
/// </example>
let generateIntegers (a: int64) (b: int64) : int64 list =
    let low = min a b
    let high = max a b
    [ 2L; 4L; 6L; 8L ] |> List.filter (fun d -> low <= d && d <= high)
