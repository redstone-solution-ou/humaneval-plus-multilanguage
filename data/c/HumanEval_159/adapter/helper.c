#include <inttypes.h>

static void test_check(int c, int64_t number, int64_t need, int64_t remaining,
                       eat_result_t expected)
{
    eat_result_t result = eat(number, need, remaining);
    if (result.total_eaten != expected.total_eaten || result.left != expected.left) {
        fprintf(stderr,
                "case %d: got {%" PRId64 ", %" PRId64 "}, expected {%" PRId64 ", %" PRId64 "}\n",
                c, result.total_eaten, result.left,
                expected.total_eaten, expected.left);
        exit(1);
    }
}
