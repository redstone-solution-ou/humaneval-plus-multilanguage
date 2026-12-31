/// Everyone knows the Fibonacci sequence, it was studied deeply by mathematicians in
/// the last couple of centuries. However, what people don't know is the Tribonacci sequence.
/// The Tribonacci sequence is defined by the recurrence:
///
///     tri(1) = 3
///     tri(n) = 1 + n / 2, if n is even.
///     tri(n) = tri(n - 1) + tri(n - 2) + tri(n + 1), if n is odd.
///
/// For example:
///
///     tri(2) = 1 + (2 / 2) = 2
///     tri(4) = 3
///     tri(3) = tri(2) + tri(1) + tri(4)
///            = 2 + 3 + 3 = 8
///
/// You are given a non-negative integer `n`. Return an array of the
/// first `n + 1` numbers of the Tribonacci sequence, starting with the number at index 0.
///
/// Examples:
///
///     tri(3) == [1.0, 3.0, 2.0, 8.0]
func tri(_ n: Int) -> [Double] {
    if n == 0 {
        return [1]
    }
    var values: [Double] = [1, 3]
    values.reserveCapacity(n + 1)
    var i = 2
    while i <= n {
        if i % 2 == 0 {
            values.append(1 + Double(i) / 2)
        } else {
            // The next index is even, so its value has a closed form.
            let next = 1 + Double(i + 1) / 2
            values.append(values[i - 1] + values[i - 2] + next)
        }
        i += 1
    }
    return values
}
