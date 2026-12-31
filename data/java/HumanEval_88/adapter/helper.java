static void check(int c, long[] array, long[] expected) {
    long[] actual = Solution.sortArray(array);
    if (!Arrays.equals(actual, expected)) {
        throw new AssertionError("case " + c + ": got " + Arrays.toString(actual)
                + ", expected " + Arrays.toString(expected));
    }
}
