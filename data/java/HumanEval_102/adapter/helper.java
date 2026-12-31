static void check(int c, long x, long y, long expected) {
    long result = Solution.chooseNum(x, y);
    if (result != expected) {
        throw new AssertionError("case " + c + ": chooseNum(" + x + ", " + y + ") returned " + result + ", expected " + expected);
    }
}
