module Solution

/// Finds the smallest divisor of n that is greater than 1, for n >= 2.
let private smallestFactor (n: int64) : int64 =
    let rec loop (d: int64) =
        if d > n / d then n
        elif n % d = 0L then d
        else loop (d + 1L)

    loop 2L

/// <summary>
/// For a given number <paramref name="n"/> (at least 2), finds the largest number
/// that divides <paramref name="n"/> evenly and is smaller than <paramref name="n"/>.
/// </summary>
/// <example>
/// <code>
/// largestDivisor 15L // 5L
/// </code>
/// </example>
let largestDivisor (n: int64) : int64 =
    n / smallestFactor n
