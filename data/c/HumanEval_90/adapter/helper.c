#include <inttypes.h>

static void test_print_optional(bool has_value, int64_t value)
{
    if (has_value) {
        fprintf(stderr, "%" PRId64, value);
    } else {
        fprintf(stderr, "none");
    }
}

static void test_check(int c, const int64_t *lst, size_t len, bool expected_found, int64_t expected)
{
    int64_t out = 0;
    bool found = next_smallest(lst, len, &out);
    if (found != expected_found || (found && out != expected)) {
        fprintf(stderr, "case %d: got ", c);
        test_print_optional(found, out);
        fprintf(stderr, ", expected ");
        test_print_optional(expected_found, expected);
        fprintf(stderr, "\n");
        exit(1);
    }
}
