static void test_check(int c, const int64_t *numbers, size_t count, bool expected)
{
    bool result = pairs_sum_to_zero(numbers, count);
    if (result != expected) {
        fprintf(stderr, "case %d: got %s, expected %s\n", c,
                result ? "true" : "false", expected ? "true" : "false");
        exit(1);
    }
}
