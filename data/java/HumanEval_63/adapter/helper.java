static void check(int c, long n, BigInteger expected) {
    BigInteger result = Solution.fibfib(n);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": fibfib(" + n + ") returned " + result + ", expected " + expected);
    }
}
