import Foundation

/// Counts the uppercase vowels (`A`, `E`, `I`, `O`, `U`) at even indices of a string.
///
/// Indices start at 0 and count the Unicode scalars of the string.
///
/// For example:
/// ```swift
/// countUpper("aBCdEf")  // returns 1
/// countUpper("abcdefg") // returns 0
/// countUpper("dBBE")    // returns 0
/// ```
///
/// - Parameter s: The string to examine.
/// - Returns: The number of uppercase vowels at even indices.
func countUpper(_ s: String) -> Int {
    fatalError("not implemented")
}
