/// Finds the vowel closest to the right end of `word` that stands between
/// two consonants (case sensitive).
///
/// Vowels at the beginning and the end of the word don't count. If no vowel
/// meets the above condition, the function returns an empty string.
///
/// You may assume that the given string contains English letters only.
///
/// Examples:
/// ```swift
/// getClosestVowel("yogurt") // "u"
/// getClosestVowel("FULL")   // "U"
/// getClosestVowel("quick")  // ""
/// getClosestVowel("ab")     // ""
/// ```
///
/// - Parameter word: A word made of English letters.
/// - Returns: The matching vowel, in its original case, or an empty string.
func getClosestVowel(_ word: String) -> String {
    let letters = Array(word.unicodeScalars)
    guard letters.count >= 3 else { return "" }

    for i in stride(from: letters.count - 2, to: 0, by: -1) {
        if isVowel(letters[i]) && !isVowel(letters[i - 1]) && !isVowel(letters[i + 1]) {
            return String(Character(letters[i]))
        }
    }
    return ""
}

private func isVowel(_ letter: Unicode.Scalar) -> Bool {
    switch letter {
    case "a", "e", "i", "o", "u", "A", "E", "I", "O", "U":
        return true
    default:
        return false
    }
}
