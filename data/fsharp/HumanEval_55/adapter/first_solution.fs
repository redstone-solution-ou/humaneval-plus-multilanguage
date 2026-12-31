module Solution

/// <summary>Returns the <paramref name="n"/>-th Fibonacci number.</summary>
/// <example>
/// <code>
/// fib 10L // 55L
/// fib 1L  // 1L
/// fib 8L  // 21L
/// </code>
/// </example>
let fib (n: int64) : int64 =
    let rec loop (current: int64) (next: int64) (remaining: int64) : int64 =
        if remaining <= 0L then current
        else loop next (current + next) (remaining - 1L)

    loop 0L 1L n
