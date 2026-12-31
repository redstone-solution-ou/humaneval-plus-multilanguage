#include <algorithm>
#include <ranges>
#include <stdexcept>
#include <string>
#include <string_view>
#include <tuple>

/// Deletes from `s` every character that is equal to any character in `c`,
/// then checks whether the resulting string is a palindrome.
///
/// A string is called a palindrome if it reads the same backward as forward.
///
/// Returns a tuple that contains the resulting string and `true` or `false`
/// for the palindrome check.
///
/// Examples:
///   reverse_delete("abcde", "ae")     returns {"bcd", false}
///   reverse_delete("abcdef", "b")     returns {"acdef", false}
///   reverse_delete("abcdedcba", "ab") returns {"cdedc", true}
std::tuple<std::string, bool> reverse_delete(std::string_view s, std::string_view c) {
    std::string kept(s);
    std::erase_if(kept, [c](char ch) { return c.contains(ch); });
    const bool is_palindrome = std::ranges::equal(kept, kept | std::views::reverse);
    return {std::move(kept), is_palindrome};
}
