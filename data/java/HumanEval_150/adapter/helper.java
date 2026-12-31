static void check(int c, long n, long x, long y, long expected) {
    long result = Solution.xOrY(n, x, y);
    if (result != expected) {
        throw new AssertionError("case " + c + ": xOrY(" + n + ", " + x + ", " + y + ") returned "
                + result + ", expected " + expected);
    }
}
