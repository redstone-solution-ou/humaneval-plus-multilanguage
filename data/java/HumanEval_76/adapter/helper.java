static void check(int c, BigInteger x, BigInteger n, boolean expected) {
    boolean result = Solution.isSimplePower(x, n);
    if (result != expected) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
