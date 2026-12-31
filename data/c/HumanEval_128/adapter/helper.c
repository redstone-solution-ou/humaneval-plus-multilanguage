#include <inttypes.h>

/* expected is NULL when the function must report that there is no result. */
static void test_check(int c, const int64_t *arr, size_t n, const int64_t *expected)
{
    int64_t result = 0;
    bool ok = prod_signs(arr, n, &result);

    if (ok == (expected != NULL) && (!ok || result == *expected)) {
        return;
    }

    fprintf(stderr, "case %d: got ", c);
    if (ok) {
        fprintf(stderr, "true with result %" PRId64, result);
    } else {
        fprintf(stderr, "false (no result)");
    }
    fprintf(stderr, ", expected ");
    if (expected != NULL) {
        fprintf(stderr, "true with result %" PRId64 "\n", *expected);
    } else {
        fprintf(stderr, "false (no result)\n");
    }
    exit(1);
}
