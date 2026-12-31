static void check(int c, String className, List<String> extensions, String expected) {
    String result = Solution.strongestExtension(className, extensions);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
