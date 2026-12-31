module Solution

/// <summary>Returns the greatest common divisor of the two integers a and b.</summary>
/// <example>
/// <code>
/// greatestCommonDivisor 3L 5L   // 1L
/// greatestCommonDivisor 25L 15L // 5L
/// </code>
/// </example>
let greatestCommonDivisor (a: int64) (b: int64) : int64 =
    let rec loop x y =
        if y = 0L then x else loop y (x % y)

    abs (loop a b)
