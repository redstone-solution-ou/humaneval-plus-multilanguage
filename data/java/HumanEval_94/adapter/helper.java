static void check(int c, long[] numbers, long expected) {
    long result = Solution.largestPrimeDigitSum(numbers);
    if (result != expected) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
