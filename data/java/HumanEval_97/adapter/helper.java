static void check(int c, long a, long b, long expected) {
    long result = Solution.multiply(a, b);
    if (result != expected) {
        throw new AssertionError("case " + c + ": multiply(" + a + ", " + b + ") returned " + result + ", expected " + expected);
    }
}
