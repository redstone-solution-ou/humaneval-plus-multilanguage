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
    throw std::logic_error("not implemented");
}
