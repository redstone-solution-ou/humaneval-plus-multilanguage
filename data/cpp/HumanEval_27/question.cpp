#include <stdexcept>
#include <string>

/// For a given string, flip lowercase characters to uppercase and uppercase
/// to lowercase.
///
/// The string is UTF-8 text, and so is the result. A character is a Unicode
/// code point, not a byte or a UTF-16 unit. Non-ASCII letters are flipped too,
/// with the full, locale-independent Unicode case mappings:
///  - one character can become several ("ß" becomes "SS");
///  - a capital sigma "Σ" at the end of a word becomes "ς", otherwise "σ";
///  - characters that are neither uppercase nor lowercase, including titlecase
///    letters such as "ǅ", stay unchanged.
///
/// Examples:
///   flip_case("Hello") returns "hELLO"
std::string flip_case(const std::string& text) {
    throw std::logic_error("not implemented");
}
