static void check(int c, long[] arr, List<String> expected) {
    List<String> result = Solution.byLength(arr);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
