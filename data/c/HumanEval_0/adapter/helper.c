static void test_check(int c, const double *numbers, size_t numbers_len, double threshold, bool expected)
{
    bool result = has_close_elements(numbers, numbers_len, threshold);
    if (result != expected) {
        fprintf(stderr, "case %d: got %s, expected %s\n", c,
                result ? "true" : "false", expected ? "true" : "false");
        exit(1);
    }
}
