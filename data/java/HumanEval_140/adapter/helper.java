static void check(int c, String text, String expected) {
    String result = Solution.fixSpaces(text);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": got "
                + (result == null ? "null" : "\"" + result + "\"")
                + ", expected \"" + expected + "\"");
    }
}
