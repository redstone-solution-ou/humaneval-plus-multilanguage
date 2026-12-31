#include <algorithm>
#include <cstddef>
#include <stdexcept>
#include <string>
#include <string_view>

/// Returns the encoded string by cycling groups of three characters.
std::string encode_cyclic(std::string_view s) {
    std::string result(s);
    // Cycle the elements of each group of length 3 one position to the left.
    // A last group with fewer than 3 elements stays unchanged.
    for (std::size_t i = 0; i + 3 <= result.size(); i += 3) {
        const auto group = result.begin() + static_cast<std::ptrdiff_t>(i);
        std::rotate(group, group + 1, group + 3);
    }
    return result;
}

/// Takes as input a string encoded with the encode_cyclic function.
/// Returns the decoded string.
std::string decode_cyclic(std::string_view s) {
    std::string result(s);
    // Cycle each full group one position to the right, to undo the encoding.
    for (std::size_t i = 0; i + 3 <= result.size(); i += 3) {
        const auto group = result.begin() + static_cast<std::ptrdiff_t>(i);
        std::rotate(group, group + 2, group + 3);
    }
    return result;
}
