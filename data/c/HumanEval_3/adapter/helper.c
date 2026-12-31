static void test_check(int c, const int64_t *operations, size_t count, bool expected)
{
    bool result = below_zero(operations, count);
    if (result != expected) {
        fprintf(stderr, "case %d: got %s, expected %s\n", c,
                result ? "true" : "false", expected ? "true" : "false");
        exit(1);
    }
}
