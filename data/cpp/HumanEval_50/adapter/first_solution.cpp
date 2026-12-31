#include <cstddef>
#include <stdexcept>
#include <string>

// Decodes a UTF-8 string into its Unicode code points.
static std::u32string to_code_points(const std::string& s) {
    std::u32string out;
    std::size_t i = 0;
    while (i < s.size()) {
        const unsigned char b = static_cast<unsigned char>(s[i]);
        const std::size_t len = b < 0x80 ? 1 : b < 0xE0 ? 2 : b < 0xF0 ? 3 : 4;
        char32_t cp = len == 1 ? b : len == 2 ? (b & 0x1F) : len == 3 ? (b & 0x0F) : (b & 0x07);
        for (std::size_t k = 1; k < len && i + k < s.size(); ++k) {
            cp = (cp << 6) | (static_cast<unsigned char>(s[i + k]) & 0x3F);
        }
        out.push_back(cp);
        i += len;
    }
    return out;
}

/// Returns the encoded string, made by shifting every character by 5 in the
/// alphabet.
///
/// `s` is UTF-8 text, and a character is a Unicode code point. A code point c
/// becomes the lowercase letter at index (c + 5 - 'a') mod 26, where the
/// remainder is always in [0, 26).
std::string encode_shift(const std::string& s) {
    std::string out;
    for (const char32_t cp : to_code_points(s)) {
        const long long shifted = static_cast<long long>(cp) + 5 - 'a';
        out.push_back(static_cast<char>('a' + (shifted % 26 + 26) % 26));
    }
    return out;
}

/// Takes as input a string encoded with the encode_shift function. Returns the
/// decoded string.
///
/// `s` is UTF-8 text, and a character is a Unicode code point, not a byte.
/// The input may also contain characters outside 'a'..'z', including non-ASCII
/// ones. They follow the same rule as in encode_shift, with the shift reversed:
/// each code point c becomes the one lowercase letter at index
/// (c - 5 - 'a') mod 26, where the remainder is always in [0, 26).
std::string decode_shift(const std::string& s) {
    std::string out;
    for (const char32_t cp : to_code_points(s)) {
        const long long shifted = static_cast<long long>(cp) - 5 - 'a';
        out.push_back(static_cast<char>('a' + (shifted % 26 + 26) % 26));
    }
    return out;
}
