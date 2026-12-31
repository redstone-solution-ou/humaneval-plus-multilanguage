static void check(int c, String txt, Solution.SplitResult expected) {
    Solution.SplitResult actual = Solution.splitWords(txt);
    if (!expected.equals(actual)) {
        throw new AssertionError("case " + c + ": got " + actual + ", expected " + expected);
    }
}
