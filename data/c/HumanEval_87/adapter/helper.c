static void test_print_coords(const coord_t *coords, size_t len)
{
    if (len > 0 && coords == NULL) {
        fprintf(stderr, "NULL (length %zu)", len);
        return;
    }
    if (len > 1000) {
        fprintf(stderr, "an array of length %zu", len);
        return;
    }
    fprintf(stderr, "{");
    for (size_t i = 0; i < len; i++) {
        fprintf(stderr, "%s{%lld, %lld}", i > 0 ? ", " : "",
                (long long)coords[i].row, (long long)coords[i].col);
    }
    fprintf(stderr, "}");
}

static void test_check(int c, const int64_t *const *lst, const size_t *row_lens, size_t n_rows, int64_t x,
                       const coord_t *expected, size_t expected_len)
{
    size_t len = SIZE_MAX; /* detects a length that is never set */
    coord_t *result = get_row(lst, row_lens, n_rows, x, &len);

    bool ok = len == expected_len && (len == 0 || result != NULL);
    for (size_t i = 0; ok && i < len; i++) {
        ok = result[i].row == expected[i].row && result[i].col == expected[i].col;
    }

    if (!ok) {
        fprintf(stderr, "case %d: got ", c);
        test_print_coords(result, len);
        fprintf(stderr, ", expected ");
        test_print_coords(expected, expected_len);
        fprintf(stderr, "\n");
        exit(1);
    }
    free(result);
}
