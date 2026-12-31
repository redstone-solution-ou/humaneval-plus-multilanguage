static void check(int c, long n, List<BigInteger> expected) {
    List<BigInteger> actual = Solution.f(n);
    if (!expected.equals(actual)) {
        throw new AssertionError("case " + c + ": f(" + n + ") returned " + actual + ", expected " + expected);
    }
}
