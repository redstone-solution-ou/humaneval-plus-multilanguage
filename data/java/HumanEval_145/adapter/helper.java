static void check(int c, long[] nums, long[] expected) {
    long[] result = Solution.orderByPoints(nums);
    if (!Arrays.equals(result, expected)) {
        throw new AssertionError("case " + c + ": got " + Arrays.toString(result)
                + ", expected " + Arrays.toString(expected));
    }
}
