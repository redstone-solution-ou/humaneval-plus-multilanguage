static void test_check(int c, const double *q, size_t q_len, double w, bool expected)
{
    bool result = will_it_fly(q, q_len, w);
    if (result != expected) {
        fprintf(stderr, "case %d: got %s, expected %s\n", c,
                result ? "true" : "false", expected ? "true" : "false");
        exit(1);
    }
}
