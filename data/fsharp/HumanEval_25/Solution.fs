module Solution

/// <summary>
/// Returns the prime factors of the given integer, ordered from smallest to largest.
/// Each factor is listed as many times as it appears in the factorization,
/// so the product of all the factors is equal to <c>n</c>.
/// </summary>
/// <example>
/// <code>
/// factorize 8L  // [2L; 2L; 2L]
/// factorize 25L // [5L; 5L]
/// factorize 70L // [2L; 5L; 7L]
/// </code>
/// </example>
let factorize (n: int64) : int64 list =
    let rec loop (divisor: int64) (remaining: int64) (factors: int64 list) =
        if remaining <= 1L then
            List.rev factors
        elif divisor > remaining / divisor then
            List.rev (remaining :: factors)
        elif remaining % divisor = 0L then
            loop divisor (remaining / divisor) (divisor :: factors)
        else
            loop (divisor + 1L) remaining factors

    loop 2L n []
