static void check(int c, String string, long expected) {
    long result = Solution.countDistinctCharacters(string);
    if (result != expected) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
