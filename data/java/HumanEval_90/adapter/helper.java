static void check(int c, long[] numbers, OptionalLong expected) {
    OptionalLong result = Solution.nextSmallest(numbers);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
