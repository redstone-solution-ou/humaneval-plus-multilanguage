static void check(int c, long[] arr, long[] expected) {
    long[] result = Solution.sortArray(arr);
    if (!Arrays.equals(result, expected)) {
        throw new AssertionError("case " + c + ": got " + Arrays.toString(result)
                + ", expected " + Arrays.toString(expected));
    }
}
