#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>

/*
 * Given an array lst of len integers, return whether or not they are sorted
 * in ascending order. If the array has more than 1 duplicate of the same
 * number, return false. Assume no negative numbers. The array may be empty
 * (len == 0), and it is not modified.
 *
 * Examples
 * is_sorted((int64_t[]){5}, 1) => true
 * is_sorted((int64_t[]){1, 2, 3, 4, 5}, 5) => true
 * is_sorted((int64_t[]){1, 3, 2, 4, 5}, 5) => false
 * is_sorted((int64_t[]){1, 2, 3, 4, 5, 6}, 6) => true
 * is_sorted((int64_t[]){1, 2, 3, 4, 5, 6, 7}, 7) => true
 * is_sorted((int64_t[]){1, 3, 2, 4, 5, 6, 7}, 7) => false
 * is_sorted((int64_t[]){1, 2, 2, 3, 3, 4}, 6) => true
 * is_sorted((int64_t[]){1, 2, 2, 2, 3, 4}, 6) => false
 */
bool is_sorted(const int64_t *lst, size_t len)
{
    (void)lst;
    (void)len;
    return false;
}
