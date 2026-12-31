static void test_check(int c, int64_t x, int64_t shift, const char *expected)
{
    char *result = circular_shift(x, shift);
    if (result == NULL) {
        fprintf(stderr, "case %d: got NULL, expected \"%s\"\n", c, expected);
        exit(1);
    }
    if (strcmp(result, expected) != 0) {
        fprintf(stderr, "case %d: got \"%s\", expected \"%s\"\n", c, result, expected);
        exit(1);
    }
    free(result);
}
