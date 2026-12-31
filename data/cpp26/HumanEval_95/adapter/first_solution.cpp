#include <algorithm>
#include <cstdint>
#include <map>
#include <stdexcept>
#include <string>
#include <variant>

using Key = std::variant<std::int64_t, std::string>;
using Value = std::variant<std::int64_t, double, std::string>;

static bool has_lower(const std::string& s) {
    return std::ranges::any_of(s, [](char c) { return c >= 'a' && c <= 'z'; });
}

static bool has_upper(const std::string& s) {
    return std::ranges::any_of(s, [](char c) { return c >= 'A' && c <= 'Z'; });
}

/// Given a map, returns true if all keys are strings in lower case or all keys
/// are strings in upper case, and false otherwise.
/// The function returns false if the given map is empty.
///
/// A string is in lower case if it contains at least one letter and none of its
/// letters is upper case; it is in upper case if it contains at least one letter
/// and none of its letters is lower case. Characters that are not letters
/// (digits, underscores, spaces, ...) are ignored.
///
/// Examples:
///   check_dict_case({{"a", "apple"}, {"b", "banana"}})                          // returns true
///   check_dict_case({{"a", "apple"}, {"A", "banana"}, {"B", "banana"}})         // returns false
///   check_dict_case({{"a", "apple"}, {8, "banana"}})                            // returns false
///   check_dict_case({{"Name", "John"}, {"Age", "36"}, {"City", "Houston"}})     // returns false
///   check_dict_case({{"STATE", "NC"}, {"ZIP", "12345"}})                        // returns true
bool check_dict_case(const std::map<Key, Value>& dict) {
    if (dict.empty()) {
        return false;
    }
    bool all_lower = true;
    bool all_upper = true;
    for (const auto& [key, value] : dict) {
        const auto* text = std::get_if<std::string>(&key);
        if (text == nullptr) {
            return false;
        }
        const bool lower = has_lower(*text);
        const bool upper = has_upper(*text);
        all_lower = all_lower && lower && !upper;
        all_upper = all_upper && upper && !lower;
    }
    return all_lower || all_upper;
}
