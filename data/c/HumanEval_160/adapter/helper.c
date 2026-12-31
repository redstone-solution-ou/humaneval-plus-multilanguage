#include <inttypes.h>

static void test_check(int c, const char *const *operators, const int64_t *operands,
                       size_t operand_count, int64_t expected)
{
    int64_t result = do_algebra(operators, operands, operand_count);
    if (result != expected) {
        fprintf(stderr, "case %d: got %" PRId64 ", expected %" PRId64 "\n",
                c, result, expected);
        exit(1);
    }
}
