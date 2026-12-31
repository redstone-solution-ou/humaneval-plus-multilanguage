/// Returns the sum of the integers from 1 through `n`.
///
/// ```swift
/// sumToN(30)   // 465
/// sumToN(100)  // 5050
/// sumToN(5)    // 15
/// sumToN(10)   // 55
/// sumToN(1)    // 1
/// ```
func sumToN(_ n: Int) -> Int {
    guard n > 0 else { return 0 }
    return n.isMultiple(of: 2) ? (n / 2) * (n + 1) : n * ((n + 1) / 2)
}
