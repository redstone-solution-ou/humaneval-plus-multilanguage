module Solution

/// The Fib4 number sequence is a sequence similar to the Fibonacci sequence that is defined as follows:
///   fib4 0L = 0I
///   fib4 1L = 0I
///   fib4 2L = 2I
///   fib4 3L = 0I
///   fib4 n = fib4 (n - 1L) + fib4 (n - 2L) + fib4 (n - 3L) + fib4 (n - 4L)
/// Write a function to efficiently compute the n-th element of the Fib4 number sequence.
/// Do not use recursion. The result can be larger than an int64, so it is a bigint.
///
/// Examples:
///   fib4 5L = 4I
///   fib4 6L = 8I
///   fib4 7L = 14I
let fib4 (n: int64) : bigint =
    let mutable a = 0I
    let mutable b = 0I
    let mutable c = 2I
    let mutable d = 0I
    for _ in 1L .. n do
        let next = a + b + c + d
        a <- b
        b <- c
        c <- d
        d <- next
    a
