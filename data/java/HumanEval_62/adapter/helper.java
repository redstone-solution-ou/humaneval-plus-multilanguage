static boolean close(double result, double expected) {
    return Math.abs(result - expected) <= 1e-06 + 1e-7 * Math.abs(expected);
}

static boolean matches(double[] result, double[] expected) {
    if (result == null || result.length != expected.length) {
        return false;
    }
    for (int i = 0; i < expected.length; i++) {
        if (!close(result[i], expected[i])) {
            return false;
        }
    }
    return true;
}

static void check(int c, double[] xs, double[] expected) {
    double[] result = Solution.derivative(xs);
    if (!matches(result, expected)) {
        throw new AssertionError("case " + c + ": got " + Arrays.toString(result)
                + ", expected " + Arrays.toString(expected));
    }
}
