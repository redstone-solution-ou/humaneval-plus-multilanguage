static void check(int c, long n, boolean expected) {
    boolean result = Solution.isEqualToSumEven(n);
    if (result != expected) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
