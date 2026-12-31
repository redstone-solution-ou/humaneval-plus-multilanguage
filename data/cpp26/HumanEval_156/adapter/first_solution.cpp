#include <array>
#include <cstdint>
#include <stdexcept>
#include <string>
#include <string_view>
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
    using namespace std::string_view_literals;
    static constexpr std::array<std::pair<std::int64_t, std::string_view>, 13> numerals{{
        {1000, "m"sv},
        {900, "cm"sv},
        {500, "d"sv},
        {400, "cd"sv},
        {100, "c"sv},
        {90, "xc"sv},
        {50, "l"sv},
        {40, "xl"sv},
        {10, "x"sv},
        {9, "ix"sv},
        {5, "v"sv},
        {4, "iv"sv},
        {1, "i"sv},
    }};

    std::string roman;
    for (const auto& [value, symbol] : numerals) {
        while (number >= value) {
            roman += symbol;
            number -= value;
        }
    }
    return roman;
}
