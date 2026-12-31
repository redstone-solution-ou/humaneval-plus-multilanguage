static void check(int c, List<BigInteger> arr, long expected) {
    long result = Solution.countNums(arr);
    if (result != expected) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
