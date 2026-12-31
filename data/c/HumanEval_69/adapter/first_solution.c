#include <stddef.h>
#include <stdint.h>

/*
 * Given a non-empty array `lst` of `len` positive integers, return the
 * greatest integer that is greater than zero and whose frequency is greater
 * than or equal to the value of the integer itself.
 * The frequency of an integer is the number of times it appears in the array.
 * If no such value exists, return -1.
 * The array is not modified.
 *
 * Examples:
 *   search((const int64_t[]){4, 1, 2, 2, 3, 1}, 6) == 2
 *   search((const int64_t[]){1, 2, 2, 3, 3, 3, 4, 4, 4}, 9) == 3
 *   search((const int64_t[]){5, 5, 4, 4, 4}, 5) == -1
 */
int64_t search(const int64_t *lst, size_t len)
{
    int64_t best = -1;

    for (size_t i = 0; i < len; i++) {
        int64_t value = lst[i];
        if (value <= 0 || value <= best) {
            continue;
        }

        int64_t count = 0;
        for (size_t j = 0; j < len; j++) {
            if (lst[j] == value) {
                count++;
            }
        }
        if (count >= value) {
            best = value;
        }
    }
    return best;
}
