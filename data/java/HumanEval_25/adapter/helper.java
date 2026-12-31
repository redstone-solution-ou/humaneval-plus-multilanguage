static void check(int c, long n, List<Long> expected) {
    List<Long> actual = Solution.factorize(n);
    if (!expected.equals(actual)) {
        throw new AssertionError("case " + c + ": got " + actual + ", expected " + expected);
    }
}
