#include <stdbool.h>
#include <stdint.h>

/*
 * Evaluate whether the given number n can be written as the sum of exactly
 * 4 positive even numbers.
 *
 * Examples:
 *   is_equal_to_sum_even(4) == false
 *   is_equal_to_sum_even(6) == false
 *   is_equal_to_sum_even(8) == true
 */
bool is_equal_to_sum_even(int64_t n)
{
    return n >= 8 && n % 2 == 0;
}
