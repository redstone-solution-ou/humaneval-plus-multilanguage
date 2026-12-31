#include <cstddef>
#include <stdexcept>
#include <string>

/// Checks whether a string is happy.
///
/// A string is happy if its length is at least 3 and every 3 consecutive
/// letters are distinct.
///
/// @param s The string to check.
/// @return true if the string is happy, false otherwise.
///
/// Examples:
///   is_happy("a")    // false
///   is_happy("aa")   // false
///   is_happy("abcd") // true
///   is_happy("aabb") // false
///   is_happy("adb")  // true
///   is_happy("xyy")  // false
bool is_happy(const std::string& s) {
    if (s.size() < 3) {
        return false;
    }
    for (std::size_t i = 0; i + 2 < s.size(); ++i) {
        if (s[i] == s[i + 1] || s[i + 1] == s[i + 2] || s[i] == s[i + 2]) {
            return false;
        }
    }
    return true;
}
