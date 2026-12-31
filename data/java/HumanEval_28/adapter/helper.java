static void check(int c, List<String> strings, String expected) {
    String result = Solution.concatenate(strings);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": got " + quote(result) + ", expected " + quote(expected));
    }
}

private static String quote(String s) {
    return s == null ? "null" : "\"" + s + "\"";
}
