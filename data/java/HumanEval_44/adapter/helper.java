static void check(int c, long x, long base, String expected) {
    String result = Solution.changeBase(x, base);
    if (!Objects.equals(result, expected)) {
        throw new AssertionError("case " + c + ": got \"" + result + "\", expected \"" + expected + "\"");
    }
}
