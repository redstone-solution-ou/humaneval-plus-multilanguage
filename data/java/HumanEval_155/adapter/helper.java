static void check(int c, BigInteger num, long expectedEven, long expectedOdd) {
    Solution.DigitCounts expected = new Solution.DigitCounts(expectedEven, expectedOdd);
    Solution.DigitCounts result = Solution.evenOddCount(num);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
