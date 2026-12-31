import Foundation

/// Returns the number of mangoes in a basket of apples, oranges and mangoes.
///
/// - Parameters:
///   - description: A string that gives the number of apples and oranges in the
///     basket, in the form `"<count> apples and <count> oranges"`.
///   - total: The total number of fruits in the basket.
/// - Returns: The number of mangoes, which is the total number of fruits minus
///   the number of apples and the number of oranges.
///
/// Examples:
/// ```swift
/// fruitDistribution("5 apples and 6 oranges", total: 19)    // 19 - 5 - 6 = 8
/// fruitDistribution("0 apples and 1 oranges", total: 3)     // 3 - 0 - 1 = 2
/// fruitDistribution("2 apples and 3 oranges", total: 100)   // 100 - 2 - 3 = 95
/// fruitDistribution("100 apples and 1 oranges", total: 120) // 120 - 100 - 1 = 19
/// ```
func fruitDistribution(_ description: String, total: Int) -> Int {
    let counts = description
        .split(whereSeparator: { $0.isWhitespace })
        .compactMap { Int($0) }
    return total - counts.reduce(0, +)
}
