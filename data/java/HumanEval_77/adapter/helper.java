static void check(int c, BigInteger a, boolean expected) {
    boolean result = Solution.isCube(a);
    if (result != expected) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
