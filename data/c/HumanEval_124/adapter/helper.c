static void test_check(int c, const char *date, bool expected)
{
    bool result = valid_date(date);
    if (result != expected) {
        fprintf(stderr, "case %d: got %s, expected %s\n", c,
                result ? "true" : "false", expected ? "true" : "false");
        exit(1);
    }
}
