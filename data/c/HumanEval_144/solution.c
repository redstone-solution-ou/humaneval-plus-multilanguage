#include <stdbool.h>
#include <stdint.h>
#include <stdlib.h>

static int64_t gcd(int64_t a, int64_t b)
{
    while (b != 0) {
        int64_t r = a % b;
        a = b;
        b = r;
    }
    return a;
}

static void parse_fraction(const char *s, int64_t *num, int64_t *den)
{
    char *end;
    *num = strtoll(s, &end, 10);
    *den = strtoll(end + 1, NULL, 10); /* skip the '/' */
}

/* Divides both values by their greatest common divisor. */
static void reduce(int64_t *num, int64_t *den)
{
    int64_t g = gcd(*num, *den);
    *num /= g;
    *den /= g;
}

/**
 * Your task is to implement a function that will simplify the expression
 * x * n. The function returns true if x * n evaluates to a whole number and
 * false otherwise. Both x and n are null-terminated string representations of
 * a fraction, and have the following format, <numerator>/<denominator>, where
 * both numerator and denominator are positive whole numbers.
 *
 * You can assume that x and n are valid fractions, and do not have zero as
 * denominator. Each numerator and each denominator fits in an int64_t, but
 * their products may not.
 *
 * simplify("1/5", "5/1") returns true
 * simplify("1/6", "2/1") returns false
 * simplify("7/10", "10/2") returns false
 */
bool simplify(const char *x, const char *n)
{
    int64_t x_num, x_den, n_num, n_den;
    parse_fraction(x, &x_num, &x_den);
    parse_fraction(n, &n_num, &n_den);

    /* Cancel every common factor, so that no product can overflow. */
    reduce(&x_num, &x_den);
    reduce(&n_num, &n_den);
    reduce(&x_num, &n_den);
    reduce(&n_num, &x_den);

    return x_den == 1 && n_den == 1;
}
