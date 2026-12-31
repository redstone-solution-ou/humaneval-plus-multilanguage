static void check(int c, String a, String b, boolean expected) {
    boolean result = Solution.cycpatternCheck(a, b);
    if (result != expected) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
