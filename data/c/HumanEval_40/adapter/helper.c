static void test_check(int c, const int64_t *l, size_t n, bool expected)
{
    bool result = triples_sum_to_zero(l, n);
    if (result != expected) {
        fprintf(stderr, "case %d: got %s, expected %s\n", c,
                result ? "true" : "false", expected ? "true" : "false");
        exit(1);
    }
}
