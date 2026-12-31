static void check(int c, String text, String expected) {
    String result = Solution.removeVowels(text);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": got " + quote(result) + ", expected " + quote(expected));
    }
}

static String quote(String s) {
    return s == null ? "null" : "\"" + s + "\"";
}
