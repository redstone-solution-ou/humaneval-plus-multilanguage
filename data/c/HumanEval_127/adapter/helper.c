static void test_check(int c, interval_t interval1, interval_t interval2, const char *expected)
{
    const char *result = intersection(interval1, interval2);
    if (result == NULL || strcmp(result, expected) != 0) {
        if (result == NULL) {
            fprintf(stderr, "case %d: got NULL, expected \"%s\"\n", c, expected);
        } else {
            fprintf(stderr, "case %d: got \"%s\", expected \"%s\"\n", c, result, expected);
        }
        exit(1);
    }
}
