module Solution

/// <summary>
/// Returns the sum of the integers from 1 to <paramref name="n"/>, inclusive.
/// </summary>
/// <example>
/// <code>
/// sumToN 30L  // 465L
/// sumToN 100L // 5050L
/// sumToN 5L   // 15L
/// sumToN 10L  // 55L
/// sumToN 1L   // 1L
/// </code>
/// </example>
let sumToN (n: int64) : int64 =
    if n < 1L then 0L
    elif n % 2L = 0L then (n / 2L) * (n + 1L)
    else n * ((n + 1L) / 2L)
