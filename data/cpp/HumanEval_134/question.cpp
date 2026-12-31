#include <stdexcept>
#include <string>

/// Returns true if the last character of the given string is an alphabetical
/// character (an ASCII letter, 'a'-'z' or 'A'-'Z') and is not a part of a
/// word, and false otherwise.
///
/// Note: a "word" is a group of characters separated by spaces.
///
/// Examples:
///   check_if_last_char_is_a_letter("apple pie")   // returns false
///   check_if_last_char_is_a_letter("apple pi e")  // returns true
///   check_if_last_char_is_a_letter("apple pi e ") // returns false
///   check_if_last_char_is_a_letter("")            // returns false
bool check_if_last_char_is_a_letter(const std::string& txt) {
    throw std::logic_error("not implemented");
}
