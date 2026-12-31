#include <stdexcept>
#include <string>

/// Returns a copy of `s` encrypted with the alphabet being rotated.
///
/// The alphabet is rotated so that each lowercase letter 'a'..'z' shifts down
/// by two multiplied by two places, wrapping around from 'z' to 'a'. All other
/// characters are left unchanged.
///
/// Examples:
///   encrypt("hi") returns "lm"
///   encrypt("asdfghjkl") returns "ewhjklnop"
///   encrypt("gf") returns "kj"
///   encrypt("et") returns "ix"
std::string encrypt(const std::string& s) {
    std::string result = s;
    for (char& c : result) {
        if (c >= 'a' && c <= 'z') {
            c = static_cast<char>('a' + (c - 'a' + 2 * 2) % 26);
        }
    }
    return result;
}
