static void check(int c, long[] numbers, long expectedSum, long expectedProduct) {
    Solution.SumProduct expected = new Solution.SumProduct(expectedSum, expectedProduct);
    Solution.SumProduct result = Solution.sumProduct(numbers);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
