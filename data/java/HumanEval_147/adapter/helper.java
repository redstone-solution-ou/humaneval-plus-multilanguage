static void check(int c, long n, long expected) {
    long result = Solution.getMaxTriples(n);
    if (result != expected) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
