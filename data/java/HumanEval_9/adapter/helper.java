static void check(int c, long[] numbers, long[] expected) {
    long[] result = Solution.rollingMax(numbers);
    if (!Arrays.equals(result, expected)) {
        throw new AssertionError("case " + c + ": got " + Arrays.toString(result)
                + ", expected " + Arrays.toString(expected));
    }
}
