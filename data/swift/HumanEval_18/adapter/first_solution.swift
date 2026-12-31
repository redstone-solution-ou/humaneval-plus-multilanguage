/// Finds how many times a given substring can be found in the original string.
/// Overlapping occurrences are counted.
///
/// The characters of the strings are Unicode code points (`String.unicodeScalars`).
///
///     howManyTimes("", "a")      // 0
///     howManyTimes("aaa", "a")   // 3
///     howManyTimes("aaaa", "aa") // 3
func howManyTimes(_ string: String, _ substring: String) -> Int {
    let text = Array(string.unicodeScalars)
    let pattern = Array(substring.unicodeScalars)
    guard pattern.count <= text.count else { return 0 }

    var count = 0
    for start in 0...(text.count - pattern.count) {
        if text[start..<(start + pattern.count)].elementsEqual(pattern) {
            count += 1
        }
    }
    return count
}
