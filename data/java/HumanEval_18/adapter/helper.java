static void check(int c, String string, String substring, long expected) {
    long result = Solution.howManyTimes(string, substring);
    if (result != expected) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
