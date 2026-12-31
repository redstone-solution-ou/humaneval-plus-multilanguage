/// Returns the greatest common divisor of two integers `a` and `b`.
///
/// ```swift
/// greatestCommonDivisor(3, 5)    // 1
/// greatestCommonDivisor(25, 15)  // 5
/// ```
func greatestCommonDivisor(_ a: Int, _ b: Int) -> Int {
    var (x, y) = (a, b)
    while y != 0 {
        (x, y) = (y, x % y)
    }
    return abs(x)
}
