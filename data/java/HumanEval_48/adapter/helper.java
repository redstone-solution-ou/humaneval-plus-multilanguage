static void check(int c, String text, boolean expected) {
    boolean result = Solution.isPalindrome(text);
    if (result != expected) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
