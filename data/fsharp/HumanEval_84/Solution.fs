module Solution

/// Returns the sum of the decimal digits of a non-negative integer.
let private digitSum (n: int64) : int64 =
    let rec loop acc rest =
        if rest = 0L then acc
        else loop (acc + rest % 10L) (rest / 10L)
    loop 0L n

/// <summary>
/// Given a non-negative integer <paramref name="n"/>, returns the sum of its
/// decimal digits, written as a binary string.
/// </summary>
/// <remarks>
/// Constraints: 0 &lt;= n &lt;= 10000.
/// </remarks>
/// <example>
/// <code>
/// solve 1000L // "1"     (the sum of the digits is 1)
/// solve 150L  // "110"   (the sum of the digits is 6)
/// solve 147L  // "1100"  (the sum of the digits is 12)
/// </code>
/// </example>
let solve (n: int64) : string =
    System.Convert.ToString(digitSum n, 2)
