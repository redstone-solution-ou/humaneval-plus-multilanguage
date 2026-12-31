#include <inttypes.h>

static void test_check(int c, int64_t n, int64_t x, int64_t y, int64_t expected)
{
    int64_t result = x_or_y(n, x, y);
    if (result != expected) {
        fprintf(stderr,
                "case %d: x_or_y(%" PRId64 ", %" PRId64 ", %" PRId64 ") returned %" PRId64
                ", expected %" PRId64 "\n",
                c, n, x, y, result, expected);
        exit(1);
    }
}
