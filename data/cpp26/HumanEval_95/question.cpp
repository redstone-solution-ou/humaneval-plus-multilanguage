#include <cstdint>
#include <map>
#include <stdexcept>
#include <string>
#include <variant>

using Key = std::variant<std::int64_t, std::string>;
using Value = std::variant<std::int64_t, double, std::string>;

/// Given a map, returns true if all keys are strings in lower case or all keys
/// are strings in upper case, and false otherwise.
/// The function returns false if the given map is empty.
///
/// Examples:
///   check_dict_case({{"a", "apple"}, {"b", "banana"}})                          // returns true
///   check_dict_case({{"a", "apple"}, {"A", "banana"}, {"B", "banana"}})         // returns false
///   check_dict_case({{"a", "apple"}, {8, "banana"}, {"a", "apple"}})            // returns false
///   check_dict_case({{"Name", "John"}, {"Age", "36"}, {"City", "Houston"}})     // returns false
///   check_dict_case({{"STATE", "NC"}, {"ZIP", "12345"}})                        // returns true
bool check_dict_case(const std::map<Key, Value>& dict) {
    throw std::logic_error("not implemented");
}
