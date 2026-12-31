#include <cstddef>
#include <stdexcept>
#include <string>
#include <vector>

// Counts the Unicode code points of all the UTF-8 strings of the list.
static std::size_t count_code_points(const std::vector<std::string>& strings) {
    std::size_t count = 0;
    for (const std::string& s : strings) {
        for (const char ch : s) {
            // Every byte that is not a continuation byte starts a code point.
            if ((static_cast<unsigned char>(ch) & 0xC0u) != 0x80u) {
                ++count;
            }
        }
    }
    return count;
}

/// Returns whichever of the two lists of strings has the smaller total number
/// of characters, summed over all the strings of the list.
///
/// If the two lists have the same number of characters, returns the first list.
///
/// The strings are encoded in UTF-8. A character is a Unicode code point, not a
/// byte: for example, "é" counts as one character although it takes two bytes.
///
/// Examples:
///   total_match({}, {}) returns {}
///   total_match({"hi", "admin"}, {"hI", "Hi"}) returns {"hI", "Hi"}
///   total_match({"hi", "admin"}, {"hi", "hi", "admin", "project"}) returns {"hi", "admin"}
///   total_match({"hi", "admin"}, {"hI", "hi", "hi"}) returns {"hI", "hi", "hi"}
///   total_match({"4"}, {"1", "2", "3", "4", "5"}) returns {"4"}
std::vector<std::string> total_match(const std::vector<std::string>& lst1, const std::vector<std::string>& lst2) {
    return count_code_points(lst1) <= count_code_points(lst2) ? lst1 : lst2;
}
