module Solution

/// <summary>
/// Given a positive integer <c>n</c>, make a pile of <c>n</c> levels of stones.
///
/// The first level has <c>n</c> stones.
/// The number of stones in the next level is:
///   - the next odd number if <c>n</c> is odd.
///   - the next even number if <c>n</c> is even.
///
/// Return the number of stones in each level as a list, where the element at
/// index <c>i</c> is the number of stones in level <c>i + 1</c>.
/// </summary>
/// <example>
/// <code>
/// makeAPile 3L // [3L; 5L; 7L]
/// </code>
/// </example>
let makeAPile (n: int64) : int64 list =
    [ for i in 0L .. n - 1L -> n + 2L * i ]
