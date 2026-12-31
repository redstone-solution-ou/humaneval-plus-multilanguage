static void check(int c, String s, String expected) {
    String result = Solution.solve(s);
    if (!expected.equals(result)) {
        throw new AssertionError(
                "case " + c + ": got " + quote(result) + ", expected " + quote(expected));
    }
}

static String quote(String text) {
    return text == null ? "null" : "\"" + text + "\"";
}
