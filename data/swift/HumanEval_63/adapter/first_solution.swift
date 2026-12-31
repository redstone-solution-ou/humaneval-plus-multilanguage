/// Returns the `n`-th element of the FibFib number sequence.
///
/// The FibFib number sequence is a sequence similar to the Fibonacci sequence
/// that is defined as follows:
///
/// - `fibfib(0) == 0`
/// - `fibfib(1) == 0`
/// - `fibfib(2) == 1`
/// - `fibfib(n) == fibfib(n - 1) + fibfib(n - 2) + fibfib(n - 3)`
///
/// Write a function to efficiently compute the `n`-th element of the sequence.
/// The result can exceed the range of `Int`, so it is an `Int128`.
///
/// Examples:
///
/// ```swift
/// fibfib(1) // 0
/// fibfib(5) // 4
/// fibfib(8) // 24
/// ```
///
/// - Parameter n: The zero-based index of the element (`n >= 0`).
/// - Returns: The `n`-th element of the sequence.
func fibfib(_ n: Int) -> Int128 {
    if n < 2 {
        return 0
    }
    var a: Int128 = 0
    var b: Int128 = 0
    var c: Int128 = 1
    for _ in 2..<n {
        (a, b, c) = (b, c, a + b + c)
    }
    return c
}
