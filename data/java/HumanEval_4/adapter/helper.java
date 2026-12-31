static void check(int c, double[] numbers, double expected) {
    double result = Solution.meanAbsoluteDeviation(numbers);
    boolean ok = result == expected
            || Math.abs(result - expected) <= 1e-06 + 1e-7 * Math.abs(expected);
    if (!ok) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
