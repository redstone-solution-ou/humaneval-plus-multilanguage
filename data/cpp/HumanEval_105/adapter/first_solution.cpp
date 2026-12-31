#include <algorithm>
#include <array>
#include <cstddef>
#include <cstdint>
#include <functional>
#include <stdexcept>
#include <string>
#include <vector>

/// Given a vector of integers, sorts the integers that are between 1 and 9
/// inclusive, reverses the resulting vector, and then replaces each digit by its
/// corresponding name from "One", "Two", "Three", "Four", "Five", "Six",
/// "Seven", "Eight", "Nine".
///
/// For example:
///   arr = {2, 1, 1, 4, 5, 8, 2, 3}
///     -> sort arr    -> {1, 1, 2, 2, 3, 4, 5, 8}
///     -> reverse arr -> {8, 5, 4, 3, 2, 2, 1, 1}
///   by_length({2, 1, 1, 4, 5, 8, 2, 3}) returns
///     {"Eight", "Five", "Four", "Three", "Two", "Two", "One", "One"}
///
/// If the vector is empty, returns an empty vector:
///   by_length({}) returns {}
///
/// If the vector has any other number, ignores it:
///   arr = {1, -1, 55}
///     -> sort arr    -> {-1, 1, 55}
///     -> reverse arr -> {55, 1, -1}
///   by_length({1, -1, 55}) returns {"One"}
std::vector<std::string> by_length(const std::vector<std::int64_t>& arr) {
    static const std::array<std::string, 9> names = {
        "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine"};

    std::vector<std::int64_t> digits;
    for (std::int64_t value : arr) {
        if (value >= 1 && value <= 9) {
            digits.push_back(value);
        }
    }
    std::sort(digits.begin(), digits.end(), std::greater<>());

    std::vector<std::string> result;
    result.reserve(digits.size());
    for (std::int64_t digit : digits) {
        result.push_back(names[static_cast<std::size_t>(digit - 1)]);
    }
    return result;
}
