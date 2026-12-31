import Foundation

/// Returns the `n`-th Fibonacci number.
///
/// ```swift
/// fib(10) // 55
/// fib(1)  // 1
/// fib(8)  // 21
/// ```
func fib(_ n: Int) -> Int {
    guard n > 0 else { return 0 }
    var previous = 0
    var current = 1
    for _ in 1..<n {
        (previous, current) = (current, previous + current)
    }
    return current
}
