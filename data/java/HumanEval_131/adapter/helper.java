static void check(int c, BigInteger n, BigInteger expected) {
    BigInteger result = Solution.digits(n);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
