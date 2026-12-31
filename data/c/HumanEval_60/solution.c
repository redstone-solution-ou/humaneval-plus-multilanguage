#include <stdint.h>
#include <stdlib.h>

/*
 * Returns the sum of the integers from 1 to n.
 *
 * Examples:
 *   sum_to_n(30)  => 465
 *   sum_to_n(100) => 5050
 *   sum_to_n(5)   => 15
 *   sum_to_n(10)  => 55
 *   sum_to_n(1)   => 1
 */
int64_t sum_to_n(int64_t n)
{
    if (n < 1) {
        return 0;
    }
    /* Halve the even factor first, so that the product does not overflow early. */
    return n % 2 == 0 ? (n / 2) * (n + 1) : n * ((n - 1) / 2 + 1);
}
