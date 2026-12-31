static void check(int c, String s, long expected) {
    long result = Solution.countUpper(s);
    if (result != expected) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
