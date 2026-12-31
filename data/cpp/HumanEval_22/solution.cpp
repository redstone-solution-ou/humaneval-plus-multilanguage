#include <any>
#include <cstdint>
#include <map>
#include <stdexcept>
#include <string>
#include <vector>

/// Filter the given list of arbitrary values, keeping only the integers,
/// in their original order.
///
/// Integers are stored in the std::any elements as std::int64_t. Elements that
/// hold any other type (bool, double, std::string, nested containers, ...) and
/// empty std::any objects are not integers and are dropped. Integers inside
/// nested containers are not extracted.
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
