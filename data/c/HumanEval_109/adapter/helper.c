static void test_check(int c, const int64_t *arr, size_t n, bool expected)
{
    bool result = move_one_ball(arr, n);
    if (result != expected) {
        fprintf(stderr, "case %d: got %s, expected %s\n", c,
                result ? "true" : "false", expected ? "true" : "false");
        exit(1);
    }
}
