static void test_check(int c, const int64_t *lst, size_t n, int64_t expected)
{
    int64_t result = solution(lst, n);

    if (result != expected) {
        fprintf(stderr, "case %d: got %lld, expected %lld\n",
                c, (long long)result, (long long)expected);
        exit(1);
    }
}
