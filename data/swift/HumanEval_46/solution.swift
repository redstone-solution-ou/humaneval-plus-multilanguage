/// The Fib4 number sequence is a sequence similar to the Fibonacci sequence that is defined as follows:
///
///     fib4(0) -> 0
///     fib4(1) -> 0
///     fib4(2) -> 2
///     fib4(3) -> 0
///     fib4(n) -> fib4(n - 1) + fib4(n - 2) + fib4(n - 3) + fib4(n - 4)
///
/// Write a function to efficiently compute the `n`-th element of the Fib4 number sequence.
/// Do not use recursion.
///
/// - Parameter n: The zero-based index of the element, `n >= 0`. The `n`-th element fits in an `Int`.
/// - Returns: The `n`-th element of the sequence.
///
/// Examples:
///
///     fib4(5) // 4
///     fib4(6) // 8
///     fib4(7) // 14
func fib4(_ n: Int) -> Int {
    let initial = [0, 0, 2, 0]
    if n < initial.count {
        return initial[n]
    }

    var (a, b, c, d) = (0, 0, 2, 0)
    // Stops exactly at the n-th element, so no larger element can overflow.
    for _ in 4...n {
        let next = a + b + c + d
        a = b
        b = c
        c = d
        d = next
    }
    return d
}
