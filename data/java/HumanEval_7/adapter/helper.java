static void check(int c, List<String> strings, String substring, List<String> expected) {
    List<String> result = Solution.filterBySubstring(strings, substring);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
