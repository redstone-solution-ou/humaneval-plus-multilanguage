#include <inttypes.h>

static void test_check(int c, int64_t x, int64_t n, bool expected)
{
    bool result = is_simple_power(x, n);
    if (result != expected) {
        fprintf(stderr,
                "case %d: is_simple_power(%" PRId64 ", %" PRId64 ") returned %s, expected %s\n",
                c, x, n, result ? "true" : "false", expected ? "true" : "false");
        exit(1);
    }
}
