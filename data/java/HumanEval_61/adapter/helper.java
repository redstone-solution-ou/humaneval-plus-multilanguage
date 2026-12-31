static void check(int c, String brackets, boolean expected) {
    boolean result = Solution.correctBracketing(brackets);
    if (result != expected) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
