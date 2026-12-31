static void check(int c, long a, long b, long expected) {
    long result = Solution.greatestCommonDivisor(a, b);
    if (result != expected) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
