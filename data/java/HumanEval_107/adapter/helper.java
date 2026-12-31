static void check(int c, long n, Solution.PalindromeCounts expected) {
    Solution.PalindromeCounts actual = Solution.evenOddPalindrome(n);
    if (!expected.equals(actual)) {
        throw new AssertionError("case " + c + ": got " + actual + ", expected " + expected);
    }
}
