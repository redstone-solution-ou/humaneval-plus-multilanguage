static void check(int c, long[] arr, int k, long[] expected) {
    long[] result = Solution.maximum(arr, k);
    if (!Arrays.equals(result, expected)) {
        throw new AssertionError("case " + c + ": got " + Arrays.toString(result)
                + ", expected " + Arrays.toString(expected));
    }
}
