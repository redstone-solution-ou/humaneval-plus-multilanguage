static void check(int c, List<String> words, String expected) {
    String result = Solution.findMax(new ArrayList<>(words));
    if (!Objects.equals(result, expected)) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
