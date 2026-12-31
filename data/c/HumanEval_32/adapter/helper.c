/* The value of the candidate's x: the terms added left to right, in doubles. */
static double test_eval(const int64_t *xs, size_t n, double x)
{
    double sum = 0.0;
    for (size_t i = 0; i < n; i++) {
        sum += (double)xs[i] * pow(x, (double)i);
    }
    return sum;
}

static void test_check(int c, const int64_t *xs, size_t n, double expected)
{
    double result = find_zero(xs, n);
    double value = test_eval(xs, n, result);
    /* The negated comparison also rejects NaN. */
    if (!(fabs(value) <= 1e-4)) {
        /* A zero within d of the result: a sign change, or a zero value. */
        double d = 1e-6 * fmax(1.0, fabs(result));
        double lo = test_eval(xs, n, result - d);
        double hi = test_eval(xs, n, result + d);
        bool near = isfinite(result) &&
                    (lo == 0.0 || hi == 0.0 ||
                     (lo < 0.0 && hi > 0.0) || (lo > 0.0 && hi < 0.0));
        if (!near) {
            fprintf(stderr,
                    "case %d: got %.17g, where the value of the sum is %.17g; "
                    "expected a zero, for example %.17g\n",
                    c, result, value, expected);
            exit(1);
        }
    }
}
