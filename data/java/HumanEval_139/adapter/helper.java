static void check(int c, long n, BigInteger expected) {
    BigInteger result = Solution.specialFactorial(n);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": specialFactorial(" + n + ") returned " + result + ", expected " + expected);
    }
}
