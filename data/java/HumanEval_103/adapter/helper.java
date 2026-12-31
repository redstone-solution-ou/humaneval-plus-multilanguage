static String describe(Object value) {
    if (value == null) {
        return "null";
    }
    if (value instanceof String s) {
        return "\"" + s + "\"";
    }
    return value + " (" + value.getClass().getSimpleName() + ")";
}

static void check(int c, long n, long m, Object expected) {
    Object result = Solution.roundedAvg(n, m);
    if (!Objects.equals(result, expected)) {
        throw new AssertionError("case " + c + ": roundedAvg(" + n + ", " + m + ") returned "
                + describe(result) + ", expected " + describe(expected));
    }
}
