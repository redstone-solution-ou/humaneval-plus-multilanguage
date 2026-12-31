/// Returns the strings that start with the given prefix, in their original order.
///
/// A character is a Unicode code point (`Unicode.Scalar`), not a grapheme cluster,
/// a byte or a UTF-16 unit. A string starts with `prefix` only when its first code
/// points are exactly the code points of `prefix`, without regard to canonical
/// equivalence. For example, `"e\u{301}"` starts with `"e"`, but `"\u{E9}"` does not.
/// Every string starts with the empty prefix.
///
/// ```swift
/// filterByPrefix([], prefix: "a")
/// // []
/// filterByPrefix(["abc", "bcd", "cde", "array"], prefix: "a")
/// // ["abc", "array"]
/// ```
///
/// - Parameters:
///   - strings: The strings to filter.
///   - prefix: The prefix to look for.
/// - Returns: The elements of `strings` that start with `prefix`.
func filterByPrefix(_ strings: [String], prefix: String) -> [String] {
    return strings.filter { $0.unicodeScalars.starts(with: prefix.unicodeScalars) }
}
