#include <algorithm>
#include <string>
#include <string_view>
#include <utility>
#include <vector>

/// Removes the strings that have an odd length from `lst`, and returns the
/// remaining strings in sorted order.
///
/// The result is sorted by ascending length. Strings of the same length are
/// sorted alphabetically (lexicographically). The input may contain
/// duplicates, and they are kept in the result.
///
/// Examples:
///   sorted_list_sum({"aa", "a", "aaa"})       returns {"aa"}
///   sorted_list_sum({"ab", "a", "aaa", "cd"}) returns {"ab", "cd"}
std::vector<std::string> sorted_list_sum(std::vector<std::string> lst) {
    std::erase_if(lst, [](const std::string& s) { return s.size() % 2 != 0; });
    std::ranges::sort(lst, {}, [](const std::string& s) {
        return std::pair{s.size(), std::string_view{s}};
    });
    return lst;
}
