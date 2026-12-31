#include <array>
#include <cstdint>
#include <stdexcept>
#include <string>
#include <utility>

/// Returns the Roman numeral equivalent of a positive integer, in lowercase.
///
/// Restrictions: 1 <= number <= 1000
///
/// Examples:
///   int_to_mini_roman(19) == "xix"
///   int_to_mini_roman(152) == "clii"
///   int_to_mini_roman(426) == "cdxxvi"
std::string int_to_mini_roman(std::int64_t number) {
    static constexpr std::array<std::pair<std::int64_t, const char*>, 13> numerals{{
        {1000, "m"}, {900, "cm"}, {500, "d"}, {400, "cd"},
        {100, "c"}, {90, "xc"}, {50, "l"}, {40, "xl"},
        {10, "x"}, {9, "ix"}, {5, "v"}, {4, "iv"}, {1, "i"},
    }};

    std::string result;
    for (const auto& [value, symbol] : numerals) {
        while (number >= value) {
            result += symbol;
            number -= value;
        }
    }
    return result;
}
