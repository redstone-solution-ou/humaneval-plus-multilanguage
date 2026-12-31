module Solution

/// Counts the prime factors of n, with multiplicity, for n >= 1.
let private countPrimeFactors (n: int64) : int =
    let rec loop (n: int64) (divisor: int64) (count: int) =
        if n < 2L then count
        elif divisor * divisor > n then count + 1
        elif n % divisor = 0L then loop (n / divisor) divisor (count + 1)
        else loop n (divisor + 1L) count

    loop n 2L 0

/// <summary>
/// Returns true if the given number is the product of exactly 3 prime numbers
/// (not necessarily distinct), and false otherwise.
/// The number <c>a</c> is less than 100, and it can be zero or negative.
/// </summary>
/// <example>
/// <code>
/// isMultiplyPrime 30L = true // 30 = 2 * 3 * 5
/// </code>
/// </example>
let isMultiplyPrime (a: int64) : bool =
    a > 1L && countPrimeFactors a = 3
