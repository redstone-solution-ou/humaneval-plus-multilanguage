#include <inttypes.h>

static void test_check(int c, int64_t n, int64_t expected)
{
    int64_t result = car_race_collision(n);
    if (result != expected) {
        fprintf(stderr, "case %d: got %" PRId64 ", expected %" PRId64 "\n",
                c, result, expected);
        exit(1);
    }
}
