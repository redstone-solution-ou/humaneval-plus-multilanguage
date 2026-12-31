static void check(int c, double[] numbers, long expected) {
    String input = Arrays.toString(numbers);
    long actual = Solution.sumSquares(numbers);
    if (actual != expected) {
        throw new AssertionError("case " + c + ": sumSquares(" + input + ") returned " + actual
                + ", expected " + expected);
    }
}
