#include <cstddef>
#include <cstdint>
#include <stdexcept>
#include <string>
#include <string_view>
#include <vector>

/// Returns the Unicode code points of a valid UTF-8 string.
std::vector<std::int64_t> code_points(std::string_view s) {
    std::vector<std::int64_t> result;
    for (std::size_t i = 0; i < s.size();) {
        const auto lead = static_cast<unsigned char>(s[i]);
        const std::size_t length = lead < 0x80 ? 1 : lead < 0xE0 ? 2 : lead < 0xF0 ? 3 : 4;
        std::int64_t cp = length == 1 ? lead : lead & (0xFF >> (length + 1));
        for (std::size_t k = 1; k < length && i + k < s.size(); ++k) {
            cp = (cp << 6) | (static_cast<unsigned char>(s[i + k]) & 0x3F);
        }
        result.push_back(cp);
        i += length;
    }
    return result;
}

/// Returns the encoded string, made by shifting every character by 5 in the
/// alphabet.
///
/// A character is a Unicode code point of the UTF-8 string `s`. Each code point
/// `cp` becomes the letter `'a' + ((cp + 5 - 'a') mod 26)`, where `mod` is the
/// mathematical modulo (its result is always in [0, 26)).
std::string encode_shift(std::string_view s) {
    std::string result;
    for (const std::int64_t cp : code_points(s)) {
        const std::int64_t offset = ((cp + 5 - 'a') % 26 + 26) % 26;
        result.push_back(static_cast<char>('a' + offset));
    }
    return result;
}

/// Takes as input a string encoded with `encode_shift`. Returns the decoded
/// string.
///
/// `s` is valid UTF-8, and a character is a Unicode code point, not a byte.
/// The input can also hold characters outside 'a'..'z', including non-ASCII
/// ones: the reverse shift applies to every code point `cp` in the same way,
/// and gives the letter `'a' + ((cp - 5 - 'a') mod 26)`, where `mod` is the
/// mathematical modulo (its result is always in [0, 26)). So the result has
/// exactly one letter in 'a'..'z' for each code point of `s`.
///
/// Examples:
///   decode_shift("fgh") returns "abc"
///   decode_shift("clknfxdnox") returns "xgfiasyijs"
std::string decode_shift(std::string_view s) {
    std::string result;
    for (const std::int64_t cp : code_points(s)) {
        const std::int64_t offset = ((cp - 5 - 'a') % 26 + 26) % 26;
        result.push_back(static_cast<char>('a' + offset));
    }
    return result;
}
