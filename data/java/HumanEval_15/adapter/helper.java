static void check(int c, long n, String expected) {
    String result = Solution.stringSequence(n);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": stringSequence(" + n + ") returned "
                + (result == null ? "null" : "\"" + result + "\"")
                + ", expected \"" + expected + "\"");
    }
}
