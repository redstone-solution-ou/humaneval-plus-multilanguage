static void check(int c, long n, long expected) {
    long result = Solution.largestDivisor(n);
    if (result != expected) {
        throw new AssertionError("case " + c + ": largestDivisor(" + n + ") returned " + result + ", expected " + expected);
    }
}
