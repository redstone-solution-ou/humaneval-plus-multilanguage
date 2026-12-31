static void check(int c, List<Long> numbers, long expected) {
    long actual = Solution.sumOddAtEvenPositions(numbers);
    if (actual != expected) {
        throw new AssertionError("case " + c + ": got " + actual + ", expected " + expected);
    }
}
