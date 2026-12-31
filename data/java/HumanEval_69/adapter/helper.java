static void check(int c, List<Long> numbers, long expected) {
    long result = Solution.search(numbers);
    if (result != expected) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
