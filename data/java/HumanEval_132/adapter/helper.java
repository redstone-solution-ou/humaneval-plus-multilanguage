static void check(int c, String string, boolean expected) {
    boolean result = Solution.isNested(string);
    if (result != expected) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
