/// Removes the strings that have an odd length from `words`, and returns the
/// remaining strings in sorted order.
///
/// The result is sorted by ascending length. Strings of the same length are
/// sorted alphabetically, by the values of their Unicode scalars. The length of
/// a string is its number of Unicode scalars.
///
/// The array may contain duplicates, and the result keeps them.
///
/// Examples:
/// ```swift
/// sortedListSum(["aa", "a", "aaa"])       // ["aa"]
/// sortedListSum(["ab", "a", "aaa", "cd"]) // ["ab", "cd"]
/// ```
///
/// - Parameter words: The strings to filter and sort.
/// - Returns: The strings of even length, sorted by length and then alphabetically.
func sortedListSum(_ words: [String]) -> [String] {
    return words
        .filter { $0.unicodeScalars.count % 2 == 0 }
        .sorted(by: isOrderedBefore)
}

/// Orders two strings by length, then by the values of their Unicode scalars.
private func isOrderedBefore(_ a: String, _ b: String) -> Bool {
    let lengthA = a.unicodeScalars.count
    let lengthB = b.unicodeScalars.count
    if lengthA != lengthB {
        return lengthA < lengthB
    }
    return a.unicodeScalars.lexicographicallyPrecedes(b.unicodeScalars)
}
