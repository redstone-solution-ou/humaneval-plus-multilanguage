static void check(int c, long n, long expected) {
    long result = Solution.primeFib(n);
    if (result != expected) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
