#include <stdexcept>
#include <string_view>

/// Returns true if the last character of `txt` is an alphabetical character
/// (an ASCII letter, 'a'-'z' or 'A'-'Z') and is not a part of a word, and
/// false otherwise.
///
/// Note: a "word" is a group of characters separated by spaces (' ').
///
/// Examples:
///   check_if_last_char_is_a_letter("apple pie")   // false
///   check_if_last_char_is_a_letter("apple pi e")  // true
///   check_if_last_char_is_a_letter("apple pi e ") // false
///   check_if_last_char_is_a_letter("")            // false
bool check_if_last_char_is_a_letter(std::string_view txt) {
    if (txt.empty()) {
        return false;
    }
    const char last = txt.back();
    const bool is_letter = (last >= 'a' && last <= 'z') || (last >= 'A' && last <= 'Z');
    return is_letter && (txt.size() == 1 || txt[txt.size() - 2] == ' ');
}
