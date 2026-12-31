module Solution

/// <summary>Returns true if the given number is prime, and false otherwise.</summary>
/// <example>
/// <code>
/// isPrime 6L     // false
/// isPrime 101L   // true
/// isPrime 11L    // true
/// isPrime 13441L // true
/// isPrime 61L    // true
/// isPrime 4L     // false
/// isPrime 1L     // false
/// </code>
/// </example>
let isPrime (n: int64) : bool =
    let rec hasNoDivisorFrom (d: int64) =
        if d > n / d then true
        elif n % d = 0L then false
        else hasNoDivisorFrom (d + 2L)

    if n < 2L then false
    elif n % 2L = 0L then n = 2L
    else hasNoDivisorFrom 3L
