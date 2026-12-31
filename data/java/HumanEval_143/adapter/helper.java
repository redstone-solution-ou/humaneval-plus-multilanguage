static void check(int c, String sentence, String expected) {
    String result = Solution.wordsInSentence(sentence);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": got "
                + (result == null ? "null" : "\"" + result + "\"")
                + ", expected \"" + expected + "\"");
    }
}
