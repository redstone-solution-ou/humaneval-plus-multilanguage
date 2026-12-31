#include <stdint.h>
#include <stdlib.h>
#include <string.h>

/* The type of the number that a value_t holds. */
typedef enum {
    VALUE_NONE,   /* no value */
    VALUE_INT,    /* as.i is set */
    VALUE_FLOAT,  /* as.d is set */
    VALUE_STRING  /* as.s is set: a real number as NUL-terminated text */
} value_kind;

typedef struct {
    value_kind kind;
    union {
        int64_t i;
        double d;
        const char *s;
    } as;
} value_t;

/* Parse a real number whose decimal separator is '.' or ','. */
static double parse_real(const char *s)
{
    size_t size = strlen(s) + 1;
    char *copy = malloc(size);
    if (copy == NULL) {
        abort();
    }
    memcpy(copy, s, size);
    for (char *p = copy; *p != '\0'; p++) {
        if (*p == ',') {
            *p = '.';
        }
    }
    double result = strtod(copy, NULL);
    free(copy);
    return result;
}

static double value_to_double(value_t v)
{
    switch (v.kind) {
    case VALUE_INT:
        return (double)v.as.i;
    case VALUE_FLOAT:
        return v.as.d;
    case VALUE_STRING:
        return parse_real(v.as.s);
    case VALUE_NONE:
        break;
    }
    return 0.0;
}

/*
 * Compare two real numbers, each given as an integer, a floating-point number
 * or a string, and return the larger one in its given type, unchanged.
 * Return a value of kind VALUE_NONE if the two numbers are equal.
 *
 * The numbers are compared by their values as doubles.
 *
 * Note: if a real number is represented as a string, the decimal separator
 * might be '.' or ','.
 *
 * The arguments are never of kind VALUE_NONE, and their strings must not be
 * modified. If the result is a string, it is the pointer that was passed in
 * the argument, so the caller has nothing new to free.
 *
 * Examples (integers, doubles and strings stand for the matching value_t):
 *   compare_one(1, 2.5)     => 2.5   (VALUE_FLOAT)
 *   compare_one(1, "2,3")   => "2,3" (VALUE_STRING)
 *   compare_one("5,1", "6") => "6"   (VALUE_STRING)
 *   compare_one("1", 1)     => VALUE_NONE
 */
value_t compare_one(value_t a, value_t b)
{
    double x = value_to_double(a);
    double y = value_to_double(b);

    if (x == y) {
        return (value_t){.kind = VALUE_NONE};
    }
    return x > y ? a : b;
}
