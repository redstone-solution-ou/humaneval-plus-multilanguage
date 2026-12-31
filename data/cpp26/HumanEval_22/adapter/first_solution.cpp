#include <any>
#include <cstdint>
#include <map>
#include <stdexcept>
#include <string>
#include <vector>

/// Filters the given list of arbitrary values, keeping only the integers,
/// in their original order.
///
/// Every integer is stored in its std::any as a std::int64_t. The other
/// elements can be of any other type, for example double, bool, std::string,
/// std::vector<std::any>, std::map<std::string, std::any>, or an empty
/// std::any. They are not integers (a bool is not an integer either), and
/// integers nested inside containers are not extracted.
///
/// Examples:
///   filter_integers({std::string("a"), 3.14, std::int64_t{5}})
///     returns {5}
///   filter_integers({std::int64_t{1}, std::int64_t{2}, std::int64_t{3},
///                    std::string("abc"), std::map<std::string, std::any>{},
///                    std::vector<std::any>{}})
///     returns {1, 2, 3}
std::vector<std::int64_t> filter_integers(const std::vector<std::any>& values) {
    std::vector<std::int64_t> result;
    for (const std::any& value : values) {
        if (const auto* integer = std::any_cast<std::int64_t>(&value)) {
            result.push_back(*integer);
        }
    }
    return result;
}
