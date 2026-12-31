#include <cstddef>
#include <stdexcept>
#include <string_view>

/// Checks whether the string `s` is happy.
///
/// A string is happy if its length is at least 3 and every 3 consecutive
/// letters are distinct.
///
/// Examples:
///   is_happy("a")    => false
///   is_happy("aa")   => false
///   is_happy("abcd") => true
///   is_happy("aabb") => false
///   is_happy("adb")  => true
///   is_happy("xyy")  => false
bool is_happy(std::string_view s) {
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
