static void check(int c, long a, long b, List<Long> expected) {
    List<Long> result = Solution.generateIntegers(a, b);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
