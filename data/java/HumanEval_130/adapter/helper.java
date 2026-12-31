static void check(int c, long n, double[] expected) {
    double[] result = Solution.tri(n);
    if (!matches(result, expected)) {
        throw new AssertionError("case " + c + ": got " + Arrays.toString(result)
                + ", expected " + Arrays.toString(expected));
    }
}

static boolean matches(double[] result, double[] expected) {
    if (result == null || result.length != expected.length) {
        return false;
    }
    for (int i = 0; i < expected.length; i++) {
        double tolerance = 1e-06 + 1e-7 * Math.abs(expected[i]);
        if (!(Math.abs(result[i] - expected[i]) <= tolerance)) {
            return false;
        }
    }
    return true;
}
