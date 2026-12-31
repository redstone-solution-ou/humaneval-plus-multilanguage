#include <stdint.h>

/**
 * Count the hexadecimal digits of a number that are primes.
 *
 * A prime number, or a prime, is a natural number greater than 1 that is not
 * a product of two smaller natural numbers.
 *
 * Hexadecimal digits are 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, A, B, C, D, E, F.
 * Prime numbers are 2, 3, 5, 7, 11, 13, 17, ...
 * So the digits to count are: 2, 3, 5, 7, B (= decimal 11), D (= decimal 13).
 *
 * @param num  the hexadecimal number, as a NUL-terminated string. The input is
 *             always correct or an empty string, and the symbols A, B, C, D,
 *             E, F are always uppercase.
 * @return the number of digits of num that are primes.
 *
 * Examples:
 *   hex_key("AB")               returns 1
 *   hex_key("1077E")            returns 2
 *   hex_key("ABED1A33")         returns 4
 *   hex_key("123456789ABCDEF0") returns 6
 *   hex_key("2020")             returns 2
 */
int64_t hex_key(const char *num)
{
    int64_t count = 0;
    for (const char *p = num; *p != '\0'; p++) {
        switch (*p) {
        case '2':
        case '3':
        case '5':
        case '7':
        case 'B':
        case 'D':
            count++;
            break;
        default:
            break;
        }
    }
    return count;
}
