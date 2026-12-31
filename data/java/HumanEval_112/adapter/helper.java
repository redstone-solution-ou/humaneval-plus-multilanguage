static void check(int c, String s, String chars, Solution.Result expected) {
    Solution.Result actual = Solution.reverseDelete(s, chars);
    if (!expected.equals(actual)) {
        throw new AssertionError("case " + c + ": got " + actual + ", expected " + expected);
    }
}
