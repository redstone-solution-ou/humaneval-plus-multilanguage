static void check(int c, String x, String n, boolean expected) {
    boolean result = Solution.simplify(x, n);
    if (result != expected) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
