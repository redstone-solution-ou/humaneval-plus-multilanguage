#include <stddef.h>
#include <stdint.h>

/*
 * Given two arrays of integers, determine whether it is possible to perform an
 * exchange of elements between them to make lst1 an array of only even numbers.
 * There is no limit on the number of exchanged elements between lst1 and lst2.
 *
 * lst1 holds lst1_size elements and lst2 holds lst2_size elements. Neither
 * array is modified. It is assumed that both arrays are non-empty.
 *
 * If it is possible to exchange elements between lst1 and lst2 to make all the
 * elements of lst1 even, return "YES". Otherwise, return "NO".
 * The result is a string literal: the caller must not modify or free it.
 *
 * For example:
 *   exchange((int64_t[]){1, 2, 3, 4}, 4, (int64_t[]){1, 2, 3, 4}, 4) => "YES"
 *   exchange((int64_t[]){1, 2, 3, 4}, 4, (int64_t[]){1, 5, 3, 4}, 4) => "NO"
 */
const char *exchange(const int64_t *lst1, size_t lst1_size, const int64_t *lst2, size_t lst2_size)
{
    return NULL;
}
