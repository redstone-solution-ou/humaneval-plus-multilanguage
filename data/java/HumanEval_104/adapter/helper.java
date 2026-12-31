static void check(int c, List<Long> x, List<Long> expected) {
    List<Long> result = Solution.uniqueDigits(x);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
