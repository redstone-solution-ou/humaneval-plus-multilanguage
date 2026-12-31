static void check(int c, double[] numbers, double threshold, boolean expected) {
    boolean result = Solution.belowThreshold(numbers, threshold);
    if (result != expected) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
