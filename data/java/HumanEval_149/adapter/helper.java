static void check(int c, List<String> lst, List<String> expected) {
    List<String> result = Solution.sortedListSum(new ArrayList<>(lst));
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
