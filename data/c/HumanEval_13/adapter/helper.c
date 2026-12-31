#include <inttypes.h>

static void test_check(int c, int64_t a, int64_t b, int64_t expected)
{
    int64_t result = greatest_common_divisor(a, b);
    if (result != expected) {
        fprintf(stderr,
                "case %d: greatest_common_divisor(%" PRId64 ", %" PRId64 ") returned %" PRId64 ", expected %" PRId64 "\n",
                c, a, b, result, expected);
        exit(1);
    }
}
