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
    fatalError("not implemented")
}
