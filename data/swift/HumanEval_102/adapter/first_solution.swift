/// Returns the largest even integer in the inclusive range from `x` to `y`.
///
/// Both `x` and `y` are positive. If the range contains no even integer
/// (including when `x` is greater than `y`), the function returns `-1`.
///
/// For example:
///
///     chooseNum(12, 15) // 14
///     chooseNum(13, 12) // -1
///
/// - Parameters:
///   - x: The lower bound of the range, inclusive.
///   - y: The upper bound of the range, inclusive.
/// - Returns: The largest even integer in the range, or `-1` if there is none.
func chooseNum(_ x: Int, _ y: Int) -> Int {
    let candidate = y.isMultiple(of: 2) ? y : y - 1
    return candidate >= x ? candidate : -1
}
