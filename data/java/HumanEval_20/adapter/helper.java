static boolean close(double result, double expected) {
    return result == expected
            || Math.abs(result - expected) <= 1e-06 + 1e-7 * Math.abs(expected);
}

static void check(int c, double[] numbers, double[] expected) {
    double[] result = Solution.findClosestElements(numbers);
    boolean ok = result != null && result.length == expected.length;
    for (int i = 0; ok && i < expected.length; i++) {
        ok = close(result[i], expected[i]);
    }
    if (!ok) {
        throw new AssertionError("case " + c + ": got " + Arrays.toString(result)
                + ", expected " + Arrays.toString(expected));
    }
}
