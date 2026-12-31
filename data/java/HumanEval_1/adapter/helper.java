static void check(int c, String parenString, List<String> expected) {
    List<String> result = Solution.separateParenGroups(parenString);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
