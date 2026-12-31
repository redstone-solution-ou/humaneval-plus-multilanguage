static void check(int c, List<Long> numbers, List<Long> expected) {
    List<Long> result = Solution.strangeSortList(new ArrayList<>(numbers));
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
