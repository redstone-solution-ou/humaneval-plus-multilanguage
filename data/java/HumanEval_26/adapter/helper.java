static void check(int c, List<Long> numbers, List<Long> expected) {
    List<Long> actual = Solution.removeDuplicates(new ArrayList<>(numbers));
    if (!expected.equals(actual)) {
        throw new AssertionError("case " + c + ": got " + actual + ", expected " + expected);
    }
}
