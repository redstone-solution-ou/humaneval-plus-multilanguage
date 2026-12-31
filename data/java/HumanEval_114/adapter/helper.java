static void check(int c, long[] nums, long expected) {
    long result = Solution.minSubArraySum(nums);
    if (result != expected) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
