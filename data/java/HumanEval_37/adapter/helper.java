static void check(int c, long[] numbers, long[] expected) {
    long[] actual = Solution.sortEven(numbers);
    if (!Arrays.equals(actual, expected)) {
        throw new AssertionError("case " + c + ": got " + Arrays.toString(actual)
                + ", expected " + Arrays.toString(expected));
    }
}
