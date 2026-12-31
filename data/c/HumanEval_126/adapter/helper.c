static void test_check(int c, const int64_t *lst, size_t len, bool expected)
{
    bool result = is_sorted(lst, len);
    if (result != expected) {
        fprintf(stderr, "case %d: got %s, expected %s\n", c,
                result ? "true" : "false", expected ? "true" : "false");
        exit(1);
    }
}
