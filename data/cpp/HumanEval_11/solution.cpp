#include <algorithm>
#include <cstddef>
#include <stdexcept>
#include <string>

/// Performs a binary XOR on two strings and returns the result as a string.
///
/// Both inputs, `a` and `b`, consist only of the characters '0' and '1'.
///
/// Example:
///   string_xor("010", "110") returns "100"
std::string string_xor(const std::string& a, const std::string& b) {
    const std::size_t n = std::min(a.size(), b.size());
    std::string result;
    result.reserve(n);
    for (std::size_t i = 0; i < n; ++i) {
        result.push_back(a[i] == b[i] ? '0' : '1');
    }
    return result;
}
