#include <stdexcept>
#include <string>
#include <string_view>

/// Encodes a message: swaps the case of all letters, then replaces every
/// vowel in the message with the letter that appears 2 places ahead of that
/// vowel in the English alphabet.
///
/// Assume that the message contains only letters and spaces. Spaces are left
/// unchanged.
///
/// Examples:
///   encode("test") returns "TGST"
///   encode("This is a message") returns "tHKS KS C MGSSCGG"
std::string encode(std::string_view message) {
    throw std::logic_error("not implemented");
}
