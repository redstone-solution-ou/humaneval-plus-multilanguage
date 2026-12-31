#include <stdint.h>

/* The number of even and odd decimal digits of an integer. */
typedef struct {
    int64_t even;
    int64_t odd;
} even_odd_count_t;

/*
 * Given an integer, return a structure that has the number of even and odd
 * decimal digits respectively. Any int64_t value is valid, INT64_MIN included.
 *
 * Examples:
 *   even_odd_count(-12) => {.even = 1, .odd = 1}
 *   even_odd_count(123) => {.even = 1, .odd = 2}
 */
even_odd_count_t even_odd_count(int64_t num)
{
    (void)num;
    return (even_odd_count_t){0, 0};
}
