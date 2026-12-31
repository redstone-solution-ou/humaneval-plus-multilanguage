/// Returns `true` if the second word, or any of its rotations, is a substring of the first word.
///
/// Characters are compared as Unicode scalars. An empty second word is a substring of every word.
///
/// Examples:
/// ```swift
/// cycpatternCheck("abcd", "abd")     // false
/// cycpatternCheck("hello", "ell")    // true
/// cycpatternCheck("whassup", "psus") // false
/// cycpatternCheck("abab", "baa")     // true
/// cycpatternCheck("efef", "eeff")    // false
/// cycpatternCheck("himenss", "simen") // true
/// ```
///
/// - Parameters:
///   - a: The word to search in.
///   - b: The word whose rotations are searched for.
/// - Returns: `true` if `a` contains `b` or a rotation of `b`, otherwise `false`.
func cycpatternCheck(_ a: String, _ b: String) -> Bool {
    let text = a.unicodeScalars.map { $0.value }
    let word = b.unicodeScalars.map { $0.value }
    let length = word.count

    if length == 0 { return true }
    if length > text.count { return false }

    // The substrings of `word + word` with the length of `word` are exactly its rotations,
    // so look for a common substring of that length.
    let doubled = word + word

    // runs[j + 1] is the length of the longest common suffix of the text read so far
    // and of doubled[0...j].
    var runs = [Int](repeating: 0, count: doubled.count + 1)
    for scalar in text {
        for j in stride(from: doubled.count - 1, through: 0, by: -1) {
            if doubled[j] == scalar {
                let run = runs[j] + 1
                if run >= length { return true }
                runs[j + 1] = run
            } else {
                runs[j + 1] = 0
            }
        }
    }
    return false
}
