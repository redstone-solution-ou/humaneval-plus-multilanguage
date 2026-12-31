#include <charconv>
#include <cstdint>
#include <ranges>
#include <string_view>
#include <system_error>

/// Returns the number of mangoes in a basket of fruit.
///
/// The basket contains only apples, oranges and mangoes. The string `s`
/// gives the number of apples and the number of oranges in the basket, and
/// `n` is the total number of fruits in the basket.
///
/// Examples:
///   fruit_distribution("5 apples and 6 oranges", 19)    // 19 - 5 - 6 = 8
///   fruit_distribution("0 apples and 1 oranges", 3)     // 3 - 0 - 1 = 2
///   fruit_distribution("2 apples and 3 oranges", 100)   // 100 - 2 - 3 = 95
///   fruit_distribution("100 apples and 1 oranges", 120) // 120 - 100 - 1 = 19
std::int64_t fruit_distribution(std::string_view s, std::int64_t n) {
    for (auto part : std::views::split(s, ' ')) {
        const std::string_view word(part.begin(), part.end());
        const char* const first = word.data();
        const char* const last = first + word.size();
        std::int64_t count = 0;
        const auto [ptr, ec] = std::from_chars(first, last, count);
        if (ec == std::errc{} && ptr == last) {
            n -= count;
        }
    }
    return n;
}
