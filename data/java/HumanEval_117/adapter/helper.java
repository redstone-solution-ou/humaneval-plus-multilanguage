static void check(int c, String s, long n, List<String> expected) {
    List<String> result = Solution.selectWords(s, n);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
