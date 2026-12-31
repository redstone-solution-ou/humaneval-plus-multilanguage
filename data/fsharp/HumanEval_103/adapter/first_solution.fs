module Solution

/// You are given two positive integers n and m. Compute the average of the
/// integers from n through m (including n and m), round it to the nearest
/// integer, and convert the result to a binary string with the prefix "0b".
/// An average that is exactly halfway between two integers is rounded to the
/// even one (for example, 26.5 is rounded to 26, and 7.5 is rounded to 8).
/// If n is greater than m, return None.
///
/// Examples:
///   roundedAvg 1L 5L = Some "0b11"
///   roundedAvg 7L 5L = None
///   roundedAvg 10L 20L = Some "0b1111"
///   roundedAvg 20L 33L = Some "0b11010"
let roundedAvg (n: int64) (m: int64) : string option =
    if n > m then
        None
    else
        // The average of consecutive integers is the midpoint of n and m.
        let diff = m - n
        let floor = n + diff / 2L
        let isHalfway = diff % 2L <> 0L
        let average = if isHalfway && floor % 2L <> 0L then floor + 1L else floor
        Some("0b" + System.Convert.ToString(average, 2))
