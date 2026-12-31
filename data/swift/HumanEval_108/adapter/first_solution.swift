/// Returns the number of elements of `numbers` whose sum of digits is greater than 0.
///
/// If a number is negative, then its first signed digit is negative:
/// for example, `-123` has the signed digits `-1`, `2` and `3`.
///
/// Examples:
///
///     countNums([]) == 0
///     countNums([-1, 11, -11]) == 1
///     countNums([1, 1, 2]) == 3
///
/// - Parameter numbers: The integers to examine.
/// - Returns: The number of elements with a sum of signed digits greater than 0.
func countNums(_ numbers: [Int]) -> Int {
    var count = 0
    for number in numbers where signedDigitSum(number) > 0 {
        count += 1
    }
    return count
}

/// Returns the sum of the digits of `number`, where the first digit
/// of a negative number counts as negative.
private func signedDigitSum(_ number: Int) -> Int {
    // `magnitude` is a UInt, so it is also safe for Int.min.
    var rest = number.magnitude
    var sum = 0
    while rest >= 10 {
        sum += Int(rest % 10)
        rest /= 10
    }
    let firstDigit = Int(rest)
    return number < 0 ? sum - firstDigit : sum + firstDigit
}
