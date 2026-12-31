#include <algorithm>
#include <cstddef>
#include <stdexcept>
#include <string>

/// Returns `s` encoded by cycling groups of three characters.
///
/// The string is split into consecutive groups of three characters, and each
/// full group "abc" becomes "bca". A last group of fewer than three characters
/// is left unchanged.
std::string encode_cyclic(const std::string& s) {
    std::string result = s;
    for (std::size_t i = 0; i + 3 <= result.size(); i += 3) {
        std::rotate(result.begin() + i, result.begin() + i + 1, result.begin() + i + 3);
    }
    return result;
}

/// Takes as input a string encoded with the `encode_cyclic` function.
/// Returns the decoded string.
std::string decode_cyclic(const std::string& s) {
    std::string result = s;
    for (std::size_t i = 0; i + 3 <= result.size(); i += 3) {
        std::rotate(result.begin() + i, result.begin() + i + 2, result.begin() + i + 3);
    }
    return result;
}
