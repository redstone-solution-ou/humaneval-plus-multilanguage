module Solution

let private isPrime (k: int64) : bool =
    let rec noDivisorFrom (d: int64) =
        d * d > k || (k % d <> 0L && noDivisorFrom (d + 1L))
    k >= 2L && noDivisorFrom 2L

/// <summary>
/// Returns all the prime numbers that are strictly less than <paramref name="n"/>,
/// in ascending order.
/// </summary>
/// <param name="n">A non-negative integer, the exclusive upper bound.</param>
/// <returns>The list of the primes less than <paramref name="n"/>.</returns>
/// <example>
/// <code>
/// countUpTo 5L  // [2L; 3L]
/// countUpTo 11L // [2L; 3L; 5L; 7L]
/// countUpTo 0L  // []
/// countUpTo 20L // [2L; 3L; 5L; 7L; 11L; 13L; 17L; 19L]
/// countUpTo 1L  // []
/// countUpTo 18L // [2L; 3L; 5L; 7L; 11L; 13L; 17L]
/// </code>
/// </example>
let countUpTo (n: int64) : int64 list =
    [ for k in 2L .. n - 1L do
        if isPrime k then
            yield k ]
