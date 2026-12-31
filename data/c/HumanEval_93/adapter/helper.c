static void test_check(int c, const char *message, const char *expected)
{
    char *result = encode(message);
    if (result == NULL) {
        fprintf(stderr, "case %d: result NULL, expected \"%s\"\n", c, expected);
        exit(1);
    }
    if (strcmp(result, expected) != 0) {
        fprintf(stderr, "case %d: result \"%s\", expected \"%s\"\n", c, result, expected);
        exit(1);
    }
    free(result);
}
