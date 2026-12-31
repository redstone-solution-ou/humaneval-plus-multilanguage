#include <cstdint>
#include <stdexcept>
#include <string>

/// Returns the number of mango fruits in a basket.
///
/// The basket contains only apples, oranges and mangoes. The string `s` gives
/// the number of apples and the number of oranges in the basket, and `n` is the
/// total number of fruits in the basket.
///
/// Examples:
///   fruit_distribution("5 apples and 6 oranges", 19)     // returns 19 - 5 - 6 = 8
///   fruit_distribution("0 apples and 1 oranges", 3)      // returns 3 - 0 - 1 = 2
///   fruit_distribution("2 apples and 3 oranges", 100)    // returns 100 - 2 - 3 = 95
///   fruit_distribution("100 apples and 1 oranges", 120)  // returns 120 - 100 - 1 = 19
std::int64_t fruit_distribution(const std::string& s, std::int64_t n) {
    std::int64_t current = 0;
    for (char ch : s) {
        if (ch >= '0' && ch <= '9') {
            current = current * 10 + (ch - '0');
        } else {
            n -= current;
            current = 0;
        }
    }
    return n - current;
}
