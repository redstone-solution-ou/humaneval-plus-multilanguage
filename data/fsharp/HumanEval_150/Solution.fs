module Solution

let private isPrime (n: int64) : bool =
    let rec hasNoDivisorFrom (d: int64) =
        if d > n / d then true
        elif n % d = 0L then false
        else hasNoDivisorFrom (d + 1L)

    n >= 2L && hasNoDivisorFrom 2L

/// <summary>
/// Returns the value of <paramref name="x"/> if <paramref name="n"/> is a prime number,
/// and the value of <paramref name="y"/> otherwise.
/// </summary>
/// <example>
/// <code>
/// xOrY 7L 34L 12L = 34L
/// xOrY 15L 8L 5L = 5L
/// </code>
/// </example>
let xOrY (n: int64) (x: int64) (y: int64) : int64 =
    if isPrime n then x else y
