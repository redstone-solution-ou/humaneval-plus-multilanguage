static void test_print_value(value_t v)
{
    switch (v.kind) {
    case VALUE_NONE:
        fprintf(stderr, "none");
        return;
    case VALUE_INT:
        fprintf(stderr, "int %lld", (long long)v.as.i);
        return;
    case VALUE_FLOAT:
        fprintf(stderr, "float %.17g", v.as.d);
        return;
    case VALUE_STRING:
        if (v.as.s == NULL) {
            fprintf(stderr, "string NULL");
        } else {
            fprintf(stderr, "string \"%s\"", v.as.s);
        }
        return;
    }
    fprintf(stderr, "invalid kind %d", (int)v.kind);
}

static bool test_double_equal(double result, double expected)
{
    if (isnan(expected)) {
        return isnan(result);
    }
    if (isinf(expected) || isinf(result)) {
        return result == expected;
    }
    return fabs(result - expected) <= 1e-06 + 1e-7 * fabs(expected);
}

static bool test_value_equal(value_t result, value_t expected)
{
    if (result.kind != expected.kind) {
        return false;
    }
    switch (expected.kind) {
    case VALUE_NONE:
        return true;
    case VALUE_INT:
        return result.as.i == expected.as.i;
    case VALUE_FLOAT:
        return test_double_equal(result.as.d, expected.as.d);
    case VALUE_STRING:
        return result.as.s != NULL && strcmp(result.as.s, expected.as.s) == 0;
    }
    return false;
}

static void test_check(int c, value_t a, value_t b, value_t expected)
{
    value_t result = compare_one(a, b);
    if (!test_value_equal(result, expected)) {
        fprintf(stderr, "case %d: got ", c);
        test_print_value(result);
        fprintf(stderr, ", expected ");
        test_print_value(expected);
        fprintf(stderr, "\n");
        exit(1);
    }
}
