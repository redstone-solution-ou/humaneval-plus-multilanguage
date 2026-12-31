#include <stdbool.h>
#include <stdint.h>

/* The kind of value that a number holds. */
typedef enum {
    NUMBER_INT,
    NUMBER_FLOAT
} number_kind;

/* A number that is either an integer or a floating-point value. */
typedef struct {
    number_kind kind;
    union {
        int64_t i; /* valid when kind == NUMBER_INT */
        double f;  /* valid when kind == NUMBER_FLOAT */
    } as;
} number;

/* Returns true if a + b == total, without signed overflow. */
static bool is_sum(int64_t a, int64_t b, int64_t total)
{
    if ((b > 0 && a > INT64_MAX - b) || (b < 0 && a < INT64_MIN - b)) {
        return false; /* the exact sum does not fit, so it cannot match */
    }
    return a + b == total;
}

/*
 * Takes 3 numbers.
 *
 * Returns true if one of the numbers is equal to the sum of the other two,
 * and all numbers are integers. Returns false in any other case.
 *
 * A number is an integer only if its kind is NUMBER_INT: a NUMBER_FLOAT is
 * never an integer, even if its value is whole (for example 3.0).
 * The integers can be any int64_t values, and the sums are the exact
 * mathematical sums (they do not wrap around).
 *
 * Examples (5 stands for a NUMBER_INT, 3.6 for a NUMBER_FLOAT):
 *   any_int(5, 2, 7)       => true
 *   any_int(3, 2, 2)       => false
 *   any_int(3, -2, 1)      => true
 *   any_int(3.6, -2.2, 2)  => false
 */
bool any_int(number x, number y, number z)
{
    if (x.kind != NUMBER_INT || y.kind != NUMBER_INT || z.kind != NUMBER_INT) {
        return false;
    }
    return is_sum(x.as.i, y.as.i, z.as.i)
        || is_sum(x.as.i, z.as.i, y.as.i)
        || is_sum(y.as.i, z.as.i, x.as.i);
}
