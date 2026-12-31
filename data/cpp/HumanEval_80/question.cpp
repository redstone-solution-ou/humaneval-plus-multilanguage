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
    throw std::logic_error("not implemented");
}
