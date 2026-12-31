import Foundation

private func isPrime(_ n: Int) -> Bool {
    if n < 2 { return false }
    var divisor = 2
    while divisor * divisor <= n {
        if n % divisor == 0 { return false }
        divisor += 1
    }
    return true
}

/// Returns the words of a sentence whose lengths are prime numbers.
///
/// The sentence contains words separated by a space. The result contains the
/// words with a prime length, joined by a single space, in the same order as
/// in the original sentence.
///
/// Example 1:
///
///     wordsInSentence("This is a test") // "is"
///
/// Example 2:
///
///     wordsInSentence("lets go for swimming") // "go for"
///
/// Constraints:
/// - The length of `sentence` is between 1 and 100.
/// - `sentence` contains only letters and the spaces between the words.
///
/// - Parameter sentence: The words, separated by a space.
/// - Returns: The words of prime length, separated by a space, or an empty
///   string if there are none.
func wordsInSentence(_ sentence: String) -> String {
    return sentence.unicodeScalars
        .split(whereSeparator: { $0.properties.isWhitespace })
        .filter { isPrime($0.count) }
        .map { String($0) }
        .joined(separator: " ")
}
