static void test_check(int c, const char *const *strings, size_t count, const char *expected)
{
    char *result = concatenate(strings, count);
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
