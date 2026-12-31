static void check(int c, String s, boolean expected) {
    boolean result = Solution.isHappy(s);
    if (result != expected) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
