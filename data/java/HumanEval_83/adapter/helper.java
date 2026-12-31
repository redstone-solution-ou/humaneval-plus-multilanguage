static void check(int c, long n, BigInteger expected) {
    BigInteger result = Solution.startsOneEnds(n);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": startsOneEnds(" + n + ") returned " + result + ", expected " + expected);
    }
}
