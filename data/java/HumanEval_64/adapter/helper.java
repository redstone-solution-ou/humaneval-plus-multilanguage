static void check(int c, String word, long expected) {
    long result = Solution.vowelsCount(word);
    if (result != expected) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
