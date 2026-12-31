static void check(int c, List<Long> nums, long expected) {
    long result = Solution.specialFilter(nums);
    if (result != expected) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
