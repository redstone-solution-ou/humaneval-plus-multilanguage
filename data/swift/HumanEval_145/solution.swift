/// Returns the sum of the decimal digits of `number`, where the leading digit
/// of a negative number counts as negative.
private func signedDigitSum(_ number: Int) -> Int {
    var rest = number.magnitude
    var sum = 0
    while rest >= 10 {
        sum += Int(rest % 10)
        rest /= 10
    }
    let leadingDigit = Int(rest)
    return number < 0 ? sum - leadingDigit : sum + leadingDigit
}

/// Sorts the given array of integers in ascending order according to the sum
/// of their digits.
///
/// The leading digit of a negative number counts as negative: the digits of
/// `-12` are `-1` and `2`, so their sum is `1`.
///
/// - Note: If several items have the same sum of digits, they are ordered by
///   their index in the original array.
///
/// For example:
/// ```swift
/// orderByPoints([1, 11, -1, -11, -12]) // [-1, -11, 1, -12, 11]
/// orderByPoints([]) // []
/// ```
///
/// - Parameter nums: The integers to sort.
/// - Returns: The integers of `nums`, ordered by the sum of their digits.
func orderByPoints(_ nums: [Int]) -> [Int] {
    let keyed = nums.enumerated().map { item in
        (points: signedDigitSum(item.element), index: item.offset, value: item.element)
    }
    return keyed
        .sorted { ($0.points, $0.index) < ($1.points, $1.index) }
        .map { $0.value }
}
