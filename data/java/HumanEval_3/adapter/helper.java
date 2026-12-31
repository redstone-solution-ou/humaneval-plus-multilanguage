static void check(int c, List<Long> operations, boolean expected) {
    boolean result = Solution.belowZero(operations);
    if (result != expected) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
