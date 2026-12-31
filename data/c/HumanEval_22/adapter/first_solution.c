#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
#include <stdlib.h>

/* The kind of data that a value_t holds. */
typedef enum {
    VALUE_NULL,
    VALUE_BOOL,
    VALUE_INT,
    VALUE_DOUBLE,
    VALUE_STRING,
    VALUE_LIST,
    VALUE_DICT
} value_type_t;

typedef struct value value_t;
typedef struct value_entry value_entry_t;

/* A dynamically typed value: `type` tells which member of `as` is valid. */
struct value {
    value_type_t type;
    union {
        bool boolean;       /* VALUE_BOOL */
        int64_t integer;    /* VALUE_INT */
        double number;      /* VALUE_DOUBLE */
        const char *string; /* VALUE_STRING */
        struct {
            const value_t *items;
            size_t count;
        } list;             /* VALUE_LIST */
        struct {
            const value_entry_t *entries;
            size_t count;
        } dict;             /* VALUE_DICT */
    } as;
};

/* A key/value pair of a VALUE_DICT. */
struct value_entry {
    value_t key;
    value_t value;
};

/**
 * Filter an array of values of any type, keeping only the integers.
 *
 * Only the top-level elements of type VALUE_INT are kept, in their original
 * order. Booleans and doubles are not integers, and the integers inside nested
 * lists or dictionaries are ignored.
 *
 * Examples (values written in JSON-like notation):
 *   filter_integers(["a", 3.14, 5], 3, &n)             returns {5}, n == 1
 *   filter_integers([1, 2, 3, "abc", {}, []], 6, &n)   returns {1, 2, 3}, n == 3
 *
 * @param values        the array to filter; it is not modified
 * @param count         the number of elements in values
 * @param result_count  out: the number of integers in the returned array
 * @return an array allocated with malloc, which the caller must free. It may be
 *         NULL when there are no integers (*result_count is then 0). If the
 *         allocation fails, returns NULL and sets *result_count to 0.
 */
int64_t *filter_integers(const value_t *values, size_t count, size_t *result_count)
{
    *result_count = 0;

    size_t total = 0;
    for (size_t i = 0; i < count; i++) {
        if (values[i].type == VALUE_INT) {
            total++;
        }
    }
    if (total == 0) {
        return NULL;
    }

    int64_t *result = malloc(total * sizeof *result);
    if (result == NULL) {
        return NULL;
    }

    size_t n = 0;
    for (size_t i = 0; i < count; i++) {
        if (values[i].type == VALUE_INT) {
            result[n++] = values[i].as.integer;
        }
    }
    *result_count = n;
    return result;
}
