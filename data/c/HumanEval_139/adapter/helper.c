static void test_check(int c, int64_t n, const char *expected)
{
    char *result = special_factorial(n);
    if (result == NULL || strcmp(result, expected) != 0) {
        fprintf(stderr, "case %d: special_factorial(%lld) returned %s, expected %s\n",
                c, (long long)n, result == NULL ? "NULL" : result, expected);
        exit(1);
    }
    free(result);
}
