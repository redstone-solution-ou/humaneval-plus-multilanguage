/// Returns only the positive numbers in the array, in their original order.
///
/// Examples:
/// ```swift
/// getPositive([-1, 2, -4, 5, 6])
/// // [2.0, 5.0, 6.0]
/// getPositive([5, 3, -5, 2, -3, 3, 9, 0, 123, 1, -10])
/// // [5.0, 3.0, 2.0, 3.0, 9.0, 123.0, 1.0]
/// ```
func getPositive(_ numbers: [Double]) -> [Double] {
    return numbers.filter { $0 > 0 }
}
