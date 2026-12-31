static void test_check(int c, int64_t n, const char *expected)
{
    char *result = starts_one_ends(n);
    if (result == NULL || strcmp(result, expected) != 0) {
        fprintf(stderr, "case %d: starts_one_ends(%lld) returned %s, expected %s\n",
                c, (long long)n, result == NULL ? "NULL" : result, expected);
        exit(1);
    }
    free(result);
}
