#include <stdexcept>
#include <string>

/// Swaps the case of the letters of a string, or reverses a string that has no
/// letters.
///
/// If a character of `s` is a letter, its case is reversed (lower to upper, or
/// upper to lower); any other character is kept as it is. If `s` contains no
/// letters at all, the string is reversed instead.
///
/// `s` is valid UTF-8 and can hold non-ASCII text, and so can the result. A
/// character is a Unicode code point, not a byte or a UTF-16 unit, so
/// reversing the string reverses its code points.
///
/// A letter is a code point of a Unicode letter category (Lu, Ll, Lt, Lm, Lo),
/// not only an ASCII letter. A letter with no other case (for example "中") is
/// unchanged, but it still counts as a letter. Titlecase letters (Lt) are also
/// unchanged. Case conversion uses the full, locale-independent Unicode
/// mappings, applied to each character on its own, so one character can become
/// several: "ß" becomes "SS".
///
/// Examples:
///   solve("1234") == "4321"
///   solve("ab") == "AB"
///   solve("#a@C") == "#A@c"
std::string solve(const std::string& s) {
    throw std::logic_error("not implemented");
}
