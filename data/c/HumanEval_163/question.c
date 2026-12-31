#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>

/*
 * Given two positive integers a and b, return the even digits between a
 * and b (both inclusive), in ascending order.
 *
 * The result is an array allocated with malloc, and its length is stored in
 * *out_len. The caller must free the array. When there are no such digits,
 * *out_len is set to 0 and the returned pointer may be NULL.
 *
 * For example:
 *   generate_integers(2, 8, &len)   => {2, 4, 6, 8}, len = 4
 *   generate_integers(8, 2, &len)   => {2, 4, 6, 8}, len = 4
 *   generate_integers(10, 14, &len) => {}, len = 0
 */
int64_t *generate_integers(int64_t a, int64_t b, size_t *out_len)
{
    (void)a;
    (void)b;
    (void)out_len;
    abort();
}
