static void check(int c, long[] numbers, boolean expected) {
    boolean result = Solution.monotonic(numbers);
    if (result != expected) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
