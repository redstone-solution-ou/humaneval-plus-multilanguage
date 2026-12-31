module Solution

let rec private firstDigit (n: int64) : int64 =
    if n < 10L then n else firstDigit (n / 10L)

let private isOdd (n: int64) : bool = n % 2L <> 0L

/// <summary>
/// Returns the number of elements of <paramref name="nums"/> that are greater than 10
/// and whose first and last digits are both odd (1, 3, 5, 7, 9).
/// </summary>
/// <example>
/// <code>
/// specialFilter [15L; -73L; 14L; -15L] // 1L
/// specialFilter [33L; -2L; -3L; 45L; 21L; 109L] // 2L
/// </code>
/// </example>
let specialFilter (nums: int64 list) : int64 =
    nums
    |> List.filter (fun n -> n > 10L && isOdd n && isOdd (firstDigit n))
    |> List.length
    |> int64
