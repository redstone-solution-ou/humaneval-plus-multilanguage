static void check(int c, List<String> strings, Optional<String> expected) {
    Optional<String> result = Solution.longest(new ArrayList<>(strings));
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
