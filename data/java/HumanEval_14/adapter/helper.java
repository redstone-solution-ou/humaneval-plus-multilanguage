static void check(int c, String string, List<String> expected) {
    List<String> actual = Solution.allPrefixes(string);
    if (!expected.equals(actual)) {
        throw new AssertionError("case " + c + ": got " + actual + ", expected " + expected);
    }
}
