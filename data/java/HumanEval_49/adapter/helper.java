static void check(int c, long n, long p, long expected) {
    long result = Solution.modp(n, p);
    if (result != expected) {
        throw new AssertionError("case " + c + ": modp(" + n + ", " + p + ") returned " + result + ", expected " + expected);
    }
}
