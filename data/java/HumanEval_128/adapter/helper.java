static void check(int c, long[] arr, OptionalLong expected) {
    OptionalLong result = Solution.prodSigns(arr);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
