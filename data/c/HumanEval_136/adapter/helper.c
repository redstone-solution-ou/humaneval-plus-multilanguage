static void test_print_optional(bool has, int64_t value)
{
    if (has) {
        fprintf(stderr, "%lld", (long long)value);
    } else {
        fprintf(stderr, "none");
    }
}

static void test_check(int c, const int64_t *lst, size_t len,
                       bool has_negative, int64_t largest_negative,
                       bool has_positive, int64_t smallest_positive)
{
    extreme_integers_t r = largest_smallest_integers(lst, len);
    bool ok = r.has_negative == has_negative
        && r.has_positive == has_positive
        && (!has_negative || r.largest_negative == largest_negative)
        && (!has_positive || r.smallest_positive == smallest_positive);

    if (!ok) {
        fprintf(stderr, "case %d: got (", c);
        test_print_optional(r.has_negative, r.largest_negative);
        fprintf(stderr, ", ");
        test_print_optional(r.has_positive, r.smallest_positive);
        fprintf(stderr, "), expected (");
        test_print_optional(has_negative, largest_negative);
        fprintf(stderr, ", ");
        test_print_optional(has_positive, smallest_positive);
        fprintf(stderr, ")\n");
        exit(1);
    }
}
