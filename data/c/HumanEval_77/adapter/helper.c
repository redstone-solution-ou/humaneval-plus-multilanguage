static void test_check(int c, int64_t a, bool expected)
{
    bool result = is_cube(a);
    if (result != expected) {
        fprintf(stderr, "case %d: is_cube(%lld) returned %s, expected %s\n",
                c, (long long)a,
                result ? "true" : "false",
                expected ? "true" : "false");
        exit(1);
    }
}
