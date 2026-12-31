static void check(int c, String musicString, List<Long> expected) {
    List<Long> result = Solution.parseMusic(musicString);
    if (!expected.equals(result)) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
