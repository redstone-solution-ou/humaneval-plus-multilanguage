static void check(int c, String word, String expected) {
    String result = Solution.getClosestVowel(word);
    if (!expected.equals(result)) {
        String shown = result == null ? "null" : "\"" + result + "\"";
        throw new AssertionError("case " + c + ": got " + shown + ", expected \"" + expected + "\"");
    }
}
