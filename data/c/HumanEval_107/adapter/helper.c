#include <inttypes.h>

static void test_check(int c, int64_t n, int64_t expected_even, int64_t expected_odd)
{
    even_odd_count_t result = even_odd_palindrome(n);
    if (result.even != expected_even || result.odd != expected_odd) {
        fprintf(stderr,
                "case %d: got {%" PRId64 ", %" PRId64 "}, expected {%" PRId64 ", %" PRId64 "}\n",
                c, result.even, result.odd, expected_even, expected_odd);
        exit(1);
    }
}
