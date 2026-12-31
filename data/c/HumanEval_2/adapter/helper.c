static void test_check(int c, double number, double expected)
{
    double result = truncate_number(number);
    if (!(fabs(result - expected) <= 1e-06 + 1e-7 * fabs(expected))) {
        fprintf(stderr, "case %d: got %.17g, expected %.17g\n", c, result, expected);
        exit(1);
    }
}
