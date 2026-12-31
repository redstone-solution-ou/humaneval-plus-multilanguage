static void check(int c, List<Number> numbers, long expected) {
    long result = Solution.doubleTheDifference(numbers);
    if (result != expected) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
