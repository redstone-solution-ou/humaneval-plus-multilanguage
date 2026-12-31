static void test_check(int c, const int64_t *arr, size_t n, size_t expected)
{
    size_t result = count_nums(arr, n);

    if (result != expected) {
        fprintf(stderr, "case %d: got %zu, expected %zu\n", c, result, expected);
        exit(1);
    }
}
