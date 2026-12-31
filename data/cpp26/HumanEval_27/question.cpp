#include <stdexcept>
#include <string>
#include <string_view>

/// For a given string, flip lowercase characters to uppercase and uppercase
/// to lowercase.
///
/// The string is valid UTF-8, and so is the result. A character is a Unicode
/// code point, not a byte or a UTF-16 unit. The flip applies to all Unicode
/// letters, not only to ASCII, and does not depend on the current locale:
///  - It uses the full Unicode case mappings, so one character can become
///    several: "ß" becomes "SS", and "ŉ" becomes "ʼN".
///  - An uppercase "Σ" at the end of a word becomes the final form "ς", and
///    "σ" elsewhere (the Final_Sigma rule of Unicode).
///  - Characters that are neither uppercase nor lowercase, titlecase
///    characters such as "ǅ" included, stay unchanged.
///
/// Examples:
///   flip_case("Hello") == "hELLO"
std::string flip_case(std::string_view string) {
    throw std::logic_error("not implemented");
}
