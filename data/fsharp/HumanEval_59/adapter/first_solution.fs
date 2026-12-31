module Solution

/// <summary>
/// Returns the largest prime factor of <paramref name="n"/>.
/// Assume that n &gt; 1 and that n is not a prime.
/// </summary>
/// <example>
/// <code>
/// largestPrimeFactor 13195L // 29L
/// largestPrimeFactor 2048L  // 2L
/// </code>
/// </example>
let largestPrimeFactor (n: int64) : int64 =
    // Every factor below `factor` is already divided out of `remaining`,
    // so the value left when factor > remaining / factor is the largest prime.
    let rec loop (remaining: int64) (factor: int64) : int64 =
        if factor > remaining / factor then remaining
        elif remaining % factor = 0L then loop (remaining / factor) factor
        else loop remaining (factor + 1L)

    loop n 2L
