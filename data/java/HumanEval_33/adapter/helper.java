static void check(int c, List<Long> l, List<Long> expected) {
    List<Long> result = Solution.sortThird(l);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
