static void test_check(int c, int64_t n, const char *expected)
{
    char *result = solve(n);
    if (result == NULL) {
        fprintf(stderr, "case %d: solve(%lld) returned NULL, expected \"%s\"\n",
                c, (long long)n, expected);
        exit(1);
    }
    if (strcmp(result, expected) != 0) {
        fprintf(stderr, "case %d: solve(%lld) returned \"%s\", expected \"%s\"\n",
                c, (long long)n, result, expected);
        exit(1);
    }
    free(result);
}
