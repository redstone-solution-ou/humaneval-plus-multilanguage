#include <ranges>
#include <stdexcept>
#include <string>
#include <string_view>

/// The inputs are two strings a and b consisting only of 1s and 0s.
/// Performs binary XOR on these inputs and returns the result also as a string.
///
/// Example:
///   string_xor("010", "110") == "100"
std::string string_xor(std::string_view a, std::string_view b) {
    return std::views::zip_transform(
               [](char x, char y) { return x == y ? '0' : '1'; }, a, b)
         | std::ranges::to<std::string>();
}
