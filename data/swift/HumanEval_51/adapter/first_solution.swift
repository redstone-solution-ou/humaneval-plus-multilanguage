/// Returns `text` with all of its vowels removed.
///
/// The vowels are the letters `a`, `e`, `i`, `o` and `u`, in lowercase or uppercase.
/// Every other character is kept, in its original order.
///
/// Examples:
/// ```swift
/// removeVowels("")                  // ""
/// removeVowels("abcdef\nghijklm")   // "bcdf\nghjklm"
/// removeVowels("abcdef")            // "bcdf"
/// removeVowels("aaaaa")             // ""
/// removeVowels("aaBAA")             // "B"
/// removeVowels("zbcd")              // "zbcd"
/// ```
func removeVowels(_ text: String) -> String {
    let vowels: Set<Unicode.Scalar> = ["a", "e", "i", "o", "u", "A", "E", "I", "O", "U"]
    var result = String.UnicodeScalarView()
    for scalar in text.unicodeScalars where !vowels.contains(scalar) {
        result.append(scalar)
    }
    return String(result)
}
