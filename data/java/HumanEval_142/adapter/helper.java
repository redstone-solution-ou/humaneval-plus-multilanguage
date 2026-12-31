static void check(int c, long[] numbers, BigInteger expected) {
    BigInteger result = Solution.sumSquares(numbers);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
