static void test_check(int c, const char *const lst[2], const char *expected)
{
    const char *result = match_parens(lst);
    if (result == NULL) {
        fprintf(stderr, "case %d: result NULL, expected \"%s\"\n", c, expected);
        exit(1);
    }
    if (strcmp(result, expected) != 0) {
        fprintf(stderr, "case %d: result \"%s\", expected \"%s\"\n", c, result, expected);
        exit(1);
    }
}
