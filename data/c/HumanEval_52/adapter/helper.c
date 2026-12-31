static void test_check(int c, const double *l, size_t l_len, double t, bool expected)
{
    bool result = below_threshold(l, l_len, t);
    if (result != expected) {
        fprintf(stderr, "case %d: got %s, expected %s\n", c,
                result ? "true" : "false", expected ? "true" : "false");
        exit(1);
    }
}
