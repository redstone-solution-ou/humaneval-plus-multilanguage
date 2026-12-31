static void check(int c, String s0, String s1, boolean expected) {
    boolean result = Solution.sameChars(s0, s1);
    if (result != expected) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
