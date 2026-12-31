static void check(int c, List<Long> numbers, long delimiter, List<Long> expected) {
    List<Long> result = Solution.intersperse(numbers, delimiter);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
