module Solution

let private isPrime (n: int64) : bool =
    let rec hasNoDivisorFrom (d: int64) =
        if d > n / d then true
        elif n % d = 0L then false
        else hasNoDivisorFrom (d + 1L)

    n >= 2L && hasNoDivisorFrom 2L

/// You are given two intervals, where each interval is a pair of integers.
/// For example, interval = (start, end) = (1L, 2L).
/// The given intervals are closed, which means that the interval (start, end)
/// includes both start and end.
/// For each given interval, it is assumed that its start is less than or equal to its end.
///
/// Your task is to determine whether the length of the intersection of these two
/// intervals is a prime number.
/// For example, the intersection of the intervals (1L, 3L) and (2L, 4L) is (2L, 3L),
/// whose length is 1, which is not a prime number.
///
/// If the length of the intersection is a prime number, return "YES",
/// otherwise, return "NO".
/// If the two intervals don't intersect, return "NO".
///
/// Examples:
///     intersection (1L, 2L) (2L, 3L) = "NO"
///     intersection (-1L, 1L) (0L, 4L) = "NO"
///     intersection (-3L, -1L) (-5L, 5L) = "YES"
let intersection (interval1: int64 * int64) (interval2: int64 * int64) : string =
    let start1, end1 = interval1
    let start2, end2 = interval2
    let length = min end1 end2 - max start1 start2
    if isPrime length then "YES" else "NO"
