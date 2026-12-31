/// Returns the number of times the digit 7 appears in the non-negative integers
/// less than `n` that are divisible by 11 or 13.
///
/// ```swift
/// fizzBuzz(50) // 0
/// fizzBuzz(78) // 2
/// fizzBuzz(79) // 3
/// ```
func fizzBuzz(_ n: Int) -> Int {
    var count = 0
    var i = 0
    while i < n {
        if i % 11 == 0 || i % 13 == 0 {
            count += countSevens(in: i)
        }
        i += 1
    }
    return count
}

/// Returns the number of digits equal to 7 in the non-negative integer `number`.
private func countSevens(in number: Int) -> Int {
    var remaining = number
    var count = 0
    while remaining > 0 {
        if remaining % 10 == 7 {
            count += 1
        }
        remaining /= 10
    }
    return count
}
