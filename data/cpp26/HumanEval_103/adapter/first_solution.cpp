#include <cstdint>
#include <format>
#include <stdexcept>
#include <string>
#include <variant>

/// You are given two positive integers n and m, and your task is to compute the
/// average of the integers from n through m (including n and m).
/// Round the answer to the nearest integer (a tie goes to the even integer) and
/// convert that to a binary string with the prefix "0b".
/// If n is greater than m, return the integer -1 instead of a string.
///
/// Examples:
///   rounded_avg(1, 5)    // std::string{"0b11"}
///   rounded_avg(7, 5)    // std::int64_t{-1}
///   rounded_avg(10, 20)  // std::string{"0b1111"}
///   rounded_avg(20, 33)  // std::string{"0b11010"}
std::variant<std::int64_t, std::string> rounded_avg(std::int64_t n, std::int64_t m) {
    if (n > m) {
        return std::int64_t{-1};
    }
    // The average of consecutive integers is (n + m) / 2.
    const std::int64_t sum = n + m;
    std::int64_t avg = sum / 2;
    if (sum % 2 != 0 && avg % 2 != 0) {
        ++avg;  // a tie goes to the even integer
    }
    return std::format("{:#b}", avg);
}
