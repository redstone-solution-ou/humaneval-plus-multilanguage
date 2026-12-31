static void check(int c, long n, BigInteger expected) {
    BigInteger result = Solution.fib4(n);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": fib4(" + n + ") returned " + result + ", expected " + expected);
    }
}
