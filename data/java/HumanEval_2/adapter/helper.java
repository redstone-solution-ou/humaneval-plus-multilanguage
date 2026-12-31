static void check(int c, double number, double expected) {
    double result = Solution.truncateNumber(number);
    boolean ok = Double.compare(result, expected) == 0
            || Math.abs(result - expected) <= 1e-06 + 1e-7 * Math.abs(expected);
    if (!ok) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
