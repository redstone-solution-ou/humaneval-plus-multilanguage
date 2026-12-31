module Solution

let private isPrime (n: int64) : bool =
    let rec hasNoDivisorFrom (d: int64) =
        if d > n / d then true
        elif n % d = 0L then false
        else hasNoDivisorFrom (d + 2L)

    if n < 2L then false
    elif n < 4L then true
    elif n % 2L = 0L then false
    else hasNoDivisorFrom 3L

let rec private digitSum (n: int64) : int64 =
    if n < 10L then n else n % 10L + digitSum (n / 10L)

/// <summary>
/// Finds the largest prime number in a list of integers and returns the sum of its decimal digits.
/// The list always contains at least one prime number.
/// </summary>
/// <example>
/// <code>
/// largestPrimeDigitSum [0L; 3L; 2L; 1L; 3L; 5L; 7L; 4L; 5L; 5L; 5L; 2L; 181L; 32L; 4L; 32L; 3L; 2L; 32L; 324L; 4L; 3L] // 10L
/// largestPrimeDigitSum [1L; 0L; 1L; 8L; 2L; 4597L; 2L; 1L; 3L; 40L; 1L; 2L; 1L; 2L; 4L; 2L; 5L; 1L] // 25L
/// largestPrimeDigitSum [1L; 3L; 1L; 32L; 5107L; 34L; 83278L; 109L; 163L; 23L; 2323L; 32L; 30L; 1L; 9L; 3L] // 13L
/// largestPrimeDigitSum [0L; 724L; 32L; 71L; 99L; 32L; 6L; 0L; 5L; 91L; 83L; 0L; 5L; 6L] // 11L
/// largestPrimeDigitSum [0L; 81L; 12L; 3L; 1L; 21L] // 3L
/// largestPrimeDigitSum [0L; 8L; 1L; 2L; 1L; 7L] // 7L
/// </code>
/// </example>
let largestPrimeDigitSum (numbers: int64 list) : int64 =
    numbers
    |> List.sortDescending
    |> List.find isPrime
    |> digitSum
