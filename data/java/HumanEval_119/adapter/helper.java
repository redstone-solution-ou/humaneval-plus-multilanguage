static void check(int c, List<String> parts, String expected) {
    String result = Solution.matchParens(parts);
    if (!Objects.equals(result, expected)) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
