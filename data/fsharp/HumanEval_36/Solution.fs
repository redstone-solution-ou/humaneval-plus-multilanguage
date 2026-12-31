module Solution

/// Counts the occurrences of the digit 7 in a non-negative integer.
let private countSevens (value: int64) : int64 =
    let rec loop (count: int64) (rest: int64) =
        if rest = 0L then count
        elif rest % 10L = 7L then loop (count + 1L) (rest / 10L)
        else loop count (rest / 10L)

    loop 0L value

/// <summary>
/// Returns the number of times the digit 7 appears in the non-negative integers
/// less than <paramref name="n"/> that are divisible by 11 or 13.
/// </summary>
/// <example>
/// <code>
/// fizzBuzz 50L // 0L
/// fizzBuzz 78L // 2L
/// fizzBuzz 79L // 3L
/// </code>
/// </example>
let fizzBuzz (n: int64) : int64 =
    let rec loop (total: int64) (i: int64) =
        if i >= n then total
        elif i % 11L = 0L || i % 13L = 0L then loop (total + countSevens i) (i + 1L)
        else loop total (i + 1L)

    loop 0L 0L
