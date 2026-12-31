static void check(int c, String parenString, List<Long> expected) {
    List<Long> actual = Solution.parseNestedParens(parenString);
    if (!expected.equals(actual)) {
        throw new AssertionError("case " + c + ": got " + actual + ", expected " + expected);
    }
}
