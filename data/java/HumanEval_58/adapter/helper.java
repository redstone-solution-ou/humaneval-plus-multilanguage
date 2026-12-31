static void check(int c, List<Long> l1, List<Long> l2, List<Long> expected) {
    List<Long> result = Solution.common(new ArrayList<>(l1), new ArrayList<>(l2));
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
