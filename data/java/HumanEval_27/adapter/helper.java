static void check(int c, String string, String expected) {
    String result = Solution.flipCase(string);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": got " + quote(result) + ", expected " + quote(expected));
    }
}

static String quote(String s) {
    return s == null ? "null" : "\"" + s + "\"";
}
