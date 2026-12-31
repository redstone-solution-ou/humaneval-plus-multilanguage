static void check(int c, String s, long n, long expected) {
    long result = Solution.fruitDistribution(s, n);
    if (result != expected) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
