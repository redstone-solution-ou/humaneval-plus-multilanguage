/// Returns the word with the maximum number of unique characters.
///
/// The list contains different words. If several words have the maximum number
/// of unique characters, returns the one that comes first in lexicographical
/// order.
///
/// A character is a Unicode scalar, and the lexicographical order compares the
/// values of the Unicode scalars.
///
/// Examples:
///
///     findMax(["name", "of", "string"]) == "string"
///     findMax(["name", "enam", "game"]) == "enam"
///     findMax(["aaaaaaa", "bb", "cc"]) == "aaaaaaa"
///
/// - Parameter words: The words to choose from.
/// - Returns: The word with the most unique characters.
func findMax(_ words: [String]) -> String {
    guard var best = words.first else { return "" }
    var bestCount = uniqueScalarCount(best)
    for word in words.dropFirst() {
        let count = uniqueScalarCount(word)
        if count > bestCount
            || (count == bestCount
                && word.unicodeScalars.lexicographicallyPrecedes(best.unicodeScalars))
        {
            best = word
            bestCount = count
        }
    }
    return best
}

private func uniqueScalarCount(_ word: String) -> Int {
    Set(word.unicodeScalars).count
}
