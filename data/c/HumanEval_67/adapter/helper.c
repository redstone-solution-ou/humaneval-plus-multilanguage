#include <inttypes.h>

static void test_check(int c, const char *s, int64_t n, int64_t expected)
{
    int64_t result = fruit_distribution(s, n);
    if (result != expected) {
        fprintf(stderr, "case %d: got %" PRId64 ", expected %" PRId64 "\n",
                c, result, expected);
        exit(1);
    }
}
