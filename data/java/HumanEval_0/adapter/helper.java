static void check(int c, double[] numbers, double threshold, boolean expected) {
    boolean result = Solution.hasCloseElements(numbers, threshold);
    if (result != expected) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
