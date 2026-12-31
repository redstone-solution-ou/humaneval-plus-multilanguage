module Solution

/// The FibFib number sequence is a sequence similar to the Fibonacci sequence that is defined as follows:
///   fibfib 0L = 0I
///   fibfib 1L = 0I
///   fibfib 2L = 1I
///   fibfib n = fibfib (n - 1L) + fibfib (n - 2L) + fibfib (n - 3L)
/// Write a function that efficiently computes the n-th element of the FibFib number sequence.
///
/// Examples:
///   fibfib 1L = 0I
///   fibfib 5L = 4I
///   fibfib 8L = 24I
let fibfib (n: int64) : bigint =
    let rec loop (i: int64) (a: bigint) (b: bigint) (c: bigint) : bigint =
        if i <= 0L then a
        else loop (i - 1L) b c (a + b + c)
    loop n 0I 0I 1I
