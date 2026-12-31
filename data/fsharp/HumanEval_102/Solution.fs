module Solution

/// Takes two positive numbers x and y and returns the biggest even integer
/// that is in the range [x, y] inclusive. If there is no such number, the
/// function returns -1L.
///
/// For example:
///     chooseNum 12L 15L = 14L
///     chooseNum 13L 12L = -1L
let chooseNum (x: int64) (y: int64) : int64 =
    let candidate = if y % 2L = 0L then y else y - 1L
    if candidate >= x then candidate else -1L
