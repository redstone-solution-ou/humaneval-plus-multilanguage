#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>

/* The type of the data that a dict_value holds. */
typedef enum {
    VALUE_INT,
    VALUE_DOUBLE,
    VALUE_STRING
} value_type;

/* A tagged value: `type` tells which member of `as` is set. */
typedef struct {
    value_type type;
    union {
        int64_t i;     /* VALUE_INT */
        double d;      /* VALUE_DOUBLE */
        const char *s; /* VALUE_STRING, NUL-terminated */
    } as;
} dict_value;

/* One key-value pair of a dictionary. */
typedef struct {
    dict_value key;
    dict_value value;
} dict_entry;

/*
 * Given a dictionary as an array of `count` entries with distinct keys,
 * return true if all keys are strings in lower case or all keys are strings
 * in upper case, else return false.
 * The function should return false if the given dictionary is empty
 * (count is 0).
 *
 * A string is in lower case if it has at least one letter and all its letters
 * are lower case, and likewise for upper case. Characters that are not
 * letters, such as '_' or digits, are otherwise ignored.
 *
 * The entries belong to the caller and must not be modified or freed.
 *
 * Examples (dictionaries are written as {key: value, ...}):
 *   {"a": "apple", "b": "banana"}                      returns true
 *   {"a": "apple", "A": "banana", "B": "banana"}       returns false
 *   {"a": "apple", 8: "banana"}                        returns false
 *   {"Name": "John", "Age": "36", "City": "Houston"}   returns false
 *   {"STATE": "NC", "ZIP": "12345"}                    returns true
 */
bool check_dict_case(const dict_entry *entries, size_t count)
{
    (void)entries;
    (void)count;
    return false;
}
