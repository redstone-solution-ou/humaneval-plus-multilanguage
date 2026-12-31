#include <stdbool.h>
#include <stddef.h>

/**
 * Check whether a string is happy.
 *
 * A string is happy if its length is at least 3 and every 3 consecutive
 * letters are distinct.
 *
 * @param s  a NUL-terminated string (never NULL); it is not modified
 * @return   true if the string is happy, false otherwise
 *
 * Examples:
 *   is_happy("a")    => false
 *   is_happy("aa")   => false
 *   is_happy("abcd") => true
 *   is_happy("aabb") => false
 *   is_happy("adb")  => true
 *   is_happy("xyy")  => false
 */
bool is_happy(const char *s)
{
    if (s[0] == '\0' || s[1] == '\0' || s[2] == '\0') {
        return false;
    }
    for (size_t i = 0; s[i + 2] != '\0'; i++) {
        if (s[i] == s[i + 1] || s[i + 1] == s[i + 2] || s[i] == s[i + 2]) {
            return false;
        }
    }
    return true;
}
