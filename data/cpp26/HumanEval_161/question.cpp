#include <stdexcept>
#include <string>
#include <string_view>

/// Swaps the case of every letter of `s`: lower case becomes upper case and
/// vice versa. Characters that are not letters are kept as they are.
/// If the string contains no letters, returns the string reversed.
///
/// `s` is valid UTF-8, and so is the result. A character is a Unicode code
/// point, not a byte or a UTF-16 unit: a string without letters is reversed
/// code point by code point.
///
/// A letter is any code point of the Unicode general category L (Lu, Ll, Lt,
/// Lm, Lo), so "é" and "日" are letters. Letters that are neither upper case
/// nor lower case (such as "日") stay unchanged, but they still count as
/// letters. The case of each letter is converted on its own with the full
/// Unicode case mapping, which can give several code points: "ß" becomes "SS".
///
/// Examples:
///   solve("1234") == "4321"
///   solve("ab") == "AB"
///   solve("#a@C") == "#A@c"
std::string solve(std::string_view s) {
    throw std::logic_error("not implemented");
}
