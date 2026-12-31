static void check(int c, long[] q, long w, boolean expected) {
    boolean result = Solution.willItFly(q, w);
    if (result != expected) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
