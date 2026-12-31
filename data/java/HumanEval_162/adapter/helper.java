static void check(int c, String text, String expected) {
    Optional<String> want = Optional.ofNullable(expected);
    Optional<String> result = Solution.stringToMd5(text);
    if (!want.equals(result)) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + want);
    }
}
