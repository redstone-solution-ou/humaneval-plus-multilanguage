#include <inttypes.h>

static void test_check(int c, const int64_t *lst, size_t len, int64_t expected)
{
    int64_t result = search(lst, len);
    if (result != expected) {
        fprintf(stderr, "case %d: got %" PRId64 ", expected %" PRId64 "\n",
                c, result, expected);
        exit(1);
    }
}
