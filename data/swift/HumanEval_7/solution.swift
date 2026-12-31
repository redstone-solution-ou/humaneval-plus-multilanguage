/// Returns whether `needle` occurs as a contiguous run in `haystack`.
private func containsBytes(_ haystack: [UInt8], _ needle: [UInt8]) -> Bool {
    if needle.isEmpty { return true }
    if needle.count > haystack.count { return false }
    for start in 0...(haystack.count - needle.count) {
        if haystack[start..<(start + needle.count)].elementsEqual(needle) {
            return true
        }
    }
    return false
}

/// Filters an array of strings, keeping only the ones that contain the given substring.
///
/// The original order is preserved. Strings are compared by their exact Unicode
/// scalars, and every string contains the empty substring.
///
///     filterBySubstring([], substring: "a")
///     // []
///     filterBySubstring(["abc", "bacd", "cde", "array"], substring: "a")
///     // ["abc", "bacd", "array"]
func filterBySubstring(_ strings: [String], substring: String) -> [String] {
    // UTF-8 is self-synchronizing, so a byte match is also a Unicode scalar match.
    let needle = Array(substring.utf8)
    return strings.filter { containsBytes(Array($0.utf8), needle) }
}
