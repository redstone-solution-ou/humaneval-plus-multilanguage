static void check(int c, long n, boolean expected) {
    boolean result = Solution.isPrime(n);
    if (result != expected) {
        throw new AssertionError("case " + c + ": isPrime(" + n + ") returned " + result + ", expected " + expected);
    }
}
