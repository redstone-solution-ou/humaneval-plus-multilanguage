static void check(int c, double a, double h, double expected) {
    double result = Solution.triangleArea(a, h);
    boolean ok = Double.compare(result, expected) == 0
            || Math.abs(result - expected) <= 1e-06 + 1e-7 * Math.abs(expected);
    if (Double.isInfinite(expected) || Double.isInfinite(result)) {
        ok = result == expected;
    }
    if (!ok) {
        throw new AssertionError("case " + c + ": triangleArea(" + a + ", " + h + ") returned "
                + result + ", expected " + expected);
    }
}
