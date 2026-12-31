#include <stddef.h>
#include <stdint.h>

/* A number that is either an integer or a floating-point value. */
typedef enum {
    NUMBER_INT,
    NUMBER_DOUBLE
} number_kind_t;

typedef struct {
    number_kind_t kind;
    union {
        int64_t i; /* valid when kind == NUMBER_INT */
        double d;  /* valid when kind == NUMBER_DOUBLE */
    };
} number_t;

/*
 * Given an array lst of n numbers, return the sum of squares of the numbers
 * in the array that are odd. Ignore numbers that are negative or not integers.
 *
 * A number is an integer only when its kind is NUMBER_INT: a NUMBER_DOUBLE
 * element is always ignored, even when its value is whole (such as 3.0).
 *
 * Examples (elements without a decimal point are of kind NUMBER_INT):
 *   double_the_difference({1, 3, 2, 0}, 4) == 1 + 9 + 0 + 0 == 10
 *   double_the_difference({-1, -2, 0}, 3) == 0
 *   double_the_difference({9, -2}, 2) == 81
 *   double_the_difference({0}, 1) == 0
 *
 * If the array is empty (n == 0), return 0.
 */
int64_t double_the_difference(const number_t *lst, size_t n)
{
    int64_t sum = 0;
    for (size_t k = 0; k < n; k++) {
        if (lst[k].kind != NUMBER_INT) {
            continue;
        }
        int64_t value = lst[k].i;
        if (value > 0 && value % 2 != 0) {
            sum += value * value;
        }
    }
    return sum;
}
