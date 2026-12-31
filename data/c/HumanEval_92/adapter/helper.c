static void test_check(int c, number x, number y, number z, bool expected)
{
    bool result = any_int(x, y, z);
    if (result != expected) {
        fprintf(stderr, "case %d: got %s, expected %s\n", c,
                result ? "true" : "false", expected ? "true" : "false");
        exit(1);
    }
}
