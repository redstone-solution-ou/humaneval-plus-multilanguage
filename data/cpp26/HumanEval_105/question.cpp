#include <cstdint>
#include <stdexcept>
#include <string>
#include <vector>

/// Given a vector of integers, sort the integers that are between 1 and 9
/// inclusive, reverse the resulting vector, and then replace each digit by its
/// corresponding name from
/// "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine".
///
/// For example:
///   arr = {2, 1, 1, 4, 5, 8, 2, 3}
///         -> sort arr    -> {1, 1, 2, 2, 3, 4, 5, 8}
///         -> reverse arr -> {8, 5, 4, 3, 2, 2, 1, 1}
///   by_length(arr) returns
///     {"Eight", "Five", "Four", "Three", "Two", "Two", "One", "One"}
///
///   If the vector is empty, return an empty vector:
///   by_length({}) returns {}
///
///   If the vector has any strange number, ignore it:
///   arr = {1, -1, 55}
///         -> sort arr    -> {-1, 1, 55}
///         -> reverse arr -> {55, 1, -1}
///   by_length(arr) returns {"One"}
std::vector<std::string> by_length(const std::vector<std::int64_t>& arr) {
    throw std::logic_error("not implemented");
}
