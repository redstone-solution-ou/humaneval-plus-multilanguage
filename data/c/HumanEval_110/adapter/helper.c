static void test_check(int c, const int64_t *lst1, size_t lst1_size, const int64_t *lst2, size_t lst2_size, const char *expected)
{
    const char *result = exchange(lst1, lst1_size, lst2, lst2_size);
    if (result == NULL) {
        fprintf(stderr, "case %d: got NULL, expected \"%s\"\n", c, expected);
        exit(1);
    }
    if (strcmp(result, expected) != 0) {
        fprintf(stderr, "case %d: got \"%s\", expected \"%s\"\n", c, result, expected);
        exit(1);
    }
}
