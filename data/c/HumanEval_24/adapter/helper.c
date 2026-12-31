#include <inttypes.h>

static void test_check(int c, int64_t n, int64_t expected)
{
    int64_t result = largest_divisor(n);
    if (result != expected) {
        fprintf(stderr, "case %d: largest_divisor(%" PRId64 ") returned %" PRId64 ", expected %" PRId64 "\n",
                c, n, result, expected);
        exit(1);
    }
}
