#include <inttypes.h>

static void test_check(int c, int64_t x, int64_t y, int64_t expected)
{
    int64_t result = choose_num(x, y);
    if (result != expected) {
        fprintf(stderr,
                "case %d: choose_num(%" PRId64 ", %" PRId64 ") returned %" PRId64
                ", expected %" PRId64 "\n",
                c, x, y, result, expected);
        exit(1);
    }
}
