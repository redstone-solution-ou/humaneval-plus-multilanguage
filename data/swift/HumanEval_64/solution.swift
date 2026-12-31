/// Returns the number of vowels in `s`, a string representing a word.
///
/// Vowels in this case are "a", "e", "i", "o" and "u". Here, "y" is also a
/// vowel, but only when it is at the end of the given word. Both uppercase
/// and lowercase letters count.
///
/// Example:
/// ```swift
/// vowelsCount("abcde") // 2
/// vowelsCount("ACEDY") // 3
/// ```
func vowelsCount(_ s: String) -> Int {
    var count = 0
    for scalar in s.unicodeScalars {
        switch scalar {
        case "a", "e", "i", "o", "u", "A", "E", "I", "O", "U":
            count += 1
        default:
            break
        }
    }
    if let last = s.unicodeScalars.last, last == "y" || last == "Y" {
        count += 1
    }
    return count
}
