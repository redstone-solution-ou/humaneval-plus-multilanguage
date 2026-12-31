#include <inttypes.h>

static inline value_t test_null(void)
{
    return (value_t){.type = VALUE_NULL};
}

static inline value_t test_bool(bool b)
{
    return (value_t){.type = VALUE_BOOL, .as.boolean = b};
}

static inline value_t test_int(int64_t i)
{
    return (value_t){.type = VALUE_INT, .as.integer = i};
}

static inline value_t test_double(double d)
{
    return (value_t){.type = VALUE_DOUBLE, .as.number = d};
}

static inline value_t test_str(const char *s)
{
    return (value_t){.type = VALUE_STRING, .as.string = s};
}

static inline value_t test_list(const value_t *items, size_t count)
{
    return (value_t){.type = VALUE_LIST, .as.list = {items, count}};
}

static inline value_t test_dict(const value_entry_t *entries, size_t count)
{
    return (value_t){.type = VALUE_DICT, .as.dict = {entries, count}};
}

static void test_print_ints(const int64_t *items, size_t count)
{
    if (items == NULL && count > 0) {
        fprintf(stderr, "NULL (count %zu)", count);
        return;
    }
    fprintf(stderr, "[");
    for (size_t i = 0; i < count; i++) {
        if (i == 50) {
            fprintf(stderr, ", ... (count %zu)", count);
            break;
        }
        fprintf(stderr, "%s%" PRId64, i > 0 ? ", " : "", items[i]);
    }
    fprintf(stderr, "]");
}

static void test_check(int c, const value_t *values, size_t count,
                       const int64_t *expected, size_t expected_count)
{
    size_t result_count = SIZE_MAX;
    int64_t *result = filter_integers(values, count, &result_count);

    bool ok = result_count == expected_count && (result != NULL || expected_count == 0);
    for (size_t i = 0; ok && i < expected_count; i++) {
        ok = result[i] == expected[i];
    }
    if (!ok) {
        fprintf(stderr, "case %d: got ", c);
        if (result_count == SIZE_MAX) {
            fprintf(stderr, "a result with *result_count not set");
        } else {
            test_print_ints(result, result_count);
        }
        fprintf(stderr, ", expected ");
        test_print_ints(expected, expected_count);
        fprintf(stderr, "\n");
        exit(1);
    }
    free(result);
}
