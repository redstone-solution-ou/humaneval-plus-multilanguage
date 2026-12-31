static void test_check(int c, const dict_entry *entries, size_t count, bool expected)
{
    bool result = check_dict_case(entries, count);
    if (result != expected) {
        fprintf(stderr, "case %d: got %s, expected %s\n", c,
                result ? "true" : "false", expected ? "true" : "false");
        exit(1);
    }
}
