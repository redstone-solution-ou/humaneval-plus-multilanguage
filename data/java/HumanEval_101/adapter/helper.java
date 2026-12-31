static void check(int c, String s, List<String> expected) {
    List<String> result = Solution.wordsString(s);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
