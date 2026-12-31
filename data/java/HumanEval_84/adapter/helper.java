static void check(int c, long n, String expected) {
    String result = Solution.solve(n);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": solve(" + n + ") returned " + result + ", expected " + expected);
    }
}
