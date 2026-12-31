#include <algorithm>
#include <format>
#include <stdexcept>
#include <string>
#include <vector>

/// Given a list of strings, where each string consists of only digits, return
/// a list of strings of the same length.
///
/// Each element i of the output should be the string
/// "the number of odd elements in the string i of the input."
/// where every letter 'i' of the words "in", "string" and "input", as well as
/// the index i itself, is replaced by the number of odd digits in the i-th
/// string of the input.
///
/// Examples:
///   odd_count({"1234567"})
///     // returns {"the number of odd elements 4n the str4ng 4 of the 4nput."}
///   odd_count({"3", "11111111"})
///     // returns {"the number of odd elements 1n the str1ng 1 of the 1nput.",
///     //          "the number of odd elements 8n the str8ng 8 of the 8nput."}
std::vector<std::string> odd_count(const std::vector<std::string>& lst) {
    std::vector<std::string> result;
    result.reserve(lst.size());
    for (const std::string& s : lst) {
        const auto n = std::ranges::count_if(s, [](char c) {
            return c >= '0' && c <= '9' && (c - '0') % 2 == 1;
        });
        result.push_back(std::format(
            "the number of odd elements {0}n the str{0}ng {0} of the {0}nput.", n));
    }
    return result;
}
