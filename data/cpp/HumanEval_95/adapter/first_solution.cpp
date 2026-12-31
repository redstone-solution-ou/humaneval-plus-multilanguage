#include <cstdint>
#include <map>
#include <stdexcept>
#include <string>
#include <variant>

/// Given a map with string keys, returns true if all keys are in lower case
/// or all keys are in upper case, and false otherwise.
///
/// A key is in lower (upper) case if it contains at least one letter and all
/// of its letters are lower (upper) case. Other characters, such as digits,
/// spaces and underscores, are ignored.
/// The values of the map have no effect on the result.
/// The function returns false if the given map is empty.
///
/// Examples:
///   check_dict_case({{"a", "apple"}, {"b", "banana"}}) returns true.
///   check_dict_case({{"a", "apple"}, {"A", "banana"}, {"B", "banana"}}) returns false.
///   check_dict_case({{"a", "apple"}, {"8", "banana"}}) returns false.
///   check_dict_case({{"Name", "John"}, {"Age", "36"}, {"City", "Houston"}}) returns false.
///   check_dict_case({{"STATE", "NC"}, {"ZIP", "12345"}}) returns true.
bool check_dict_case(const std::map<std::string, std::variant<std::int64_t, double, std::string>>& dict) {
    if (dict.empty()) {
        return false;
    }
    bool all_lower = true;
    bool all_upper = true;
    for (const auto& entry : dict) {
        bool has_lower = false;
        bool has_upper = false;
        for (char ch : entry.first) {
            if (ch >= 'a' && ch <= 'z') {
                has_lower = true;
            } else if (ch >= 'A' && ch <= 'Z') {
                has_upper = true;
            }
        }
        all_lower = all_lower && has_lower && !has_upper;
        all_upper = all_upper && has_upper && !has_lower;
    }
    return all_lower || all_upper;
}
