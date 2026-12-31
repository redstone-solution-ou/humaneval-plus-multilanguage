#include <stdexcept>
#include <string>

/// Encodes a message: swaps the case of all letters, and replaces each vowel
/// in the message with the letter that appears 2 places ahead of that vowel
/// in the English alphabet.
///
/// Assume that the message contains only letters (and spaces, which are left
/// unchanged).
///
/// Examples:
///   encode("test")              // returns "TGST"
///   encode("This is a message") // returns "tHKS KS C MGSSCGG"
std::string encode(const std::string& message) {
    static const std::string vowels = "aeiouAEIOU";
    std::string result = message;
    for (char& c : result) {
        if (c >= 'a' && c <= 'z') {
            c = static_cast<char>(c - 'a' + 'A');
        } else if (c >= 'A' && c <= 'Z') {
            c = static_cast<char>(c - 'A' + 'a');
        }
        if (vowels.find(c) != std::string::npos) {
            c = static_cast<char>(c + 2);
        }
    }
    return result;
}
