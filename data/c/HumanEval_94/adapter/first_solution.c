#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>

static bool is_prime(int64_t n)
{
    if (n < 2) {
        return false;
    }
    if (n % 2 == 0) {
        return n == 2;
    }
    for (int64_t d = 3; d <= n / d; d += 2) {
        if (n % d == 0) {
            return false;
        }
    }
    return true;
}

/*
 * You are given an array `lst` of `lst_len` integers.
 * Find the largest prime value in it and return the sum of its decimal digits.
 *
 * The array contains at least one prime. It may also contain negative values,
 * which are never prime. The array is not modified.
 *
 * Examples:
 *   lst = {0,3,2,1,3,5,7,4,5,5,5,2,181,32,4,32,3,2,32,324,4,3}, lst_len = 22
 *     => 10
 *   lst = {1,0,1,8,2,4597,2,1,3,40,1,2,1,2,4,2,5,1}, lst_len = 18
 *     => 25
 *   lst = {1,3,1,32,5107,34,83278,109,163,23,2323,32,30,1,9,3}, lst_len = 16
 *     => 13
 *   lst = {0,724,32,71,99,32,6,0,5,91,83,0,5,6}, lst_len = 14
 *     => 11
 *   lst = {0,81,12,3,1,21}, lst_len = 6
 *     => 3
 *   lst = {0,8,1,2,1,7}, lst_len = 6
 *     => 7
 */
int64_t skjkasdkd(const int64_t *lst, size_t lst_len)
{
    int64_t largest = 0;
    for (size_t i = 0; i < lst_len; i++) {
        if (lst[i] > largest && is_prime(lst[i])) {
            largest = lst[i];
        }
    }

    int64_t sum = 0;
    while (largest > 0) {
        sum += largest % 10;
        largest /= 10;
    }
    return sum;
}
