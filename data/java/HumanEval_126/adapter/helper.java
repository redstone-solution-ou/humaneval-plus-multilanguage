static void check(int c, List<Long> numbers, boolean expected) {
    boolean result = Solution.isSorted(numbers);
    if (result != expected) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
