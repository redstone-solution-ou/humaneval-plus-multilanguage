#include <stdexcept>
#include <string>
#include <string_view>

/// Returns `s` encrypted with the alphabet being rotated.
///
/// The alphabet is rotated in such a manner that each letter shifts down by
/// two multiplied by two places (four places), wrapping around from 'z' to 'a'.
/// Only the lowercase letters 'a' to 'z' are rotated; every other character is
/// kept unchanged.
///
/// Examples:
///   encrypt("hi")        returns "lm"
///   encrypt("asdfghjkl") returns "ewhjklnop"
///   encrypt("gf")        returns "kj"
///   encrypt("et")        returns "ix"
std::string encrypt(std::string_view s) {
    constexpr int shift = 2 * 2;
    std::string result{s};
    for (char& ch : result) {
        if (ch >= 'a' && ch <= 'z') {
            ch = static_cast<char>('a' + (ch - 'a' + shift) % 26);
        }
    }
    return result;
}
