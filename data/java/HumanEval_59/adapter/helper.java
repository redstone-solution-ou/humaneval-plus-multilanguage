static void check(int c, long n, long expected) {
    long result = Solution.largestPrimeFactor(n);
    if (result != expected) {
        throw new AssertionError("case " + c + ": largestPrimeFactor(" + n + ") returned " + result + ", expected " + expected);
    }
}
