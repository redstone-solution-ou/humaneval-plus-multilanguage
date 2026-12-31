static void check(int c, String txt, boolean expected) {
    boolean result = Solution.checkIfLastCharIsALetter(txt);
    if (result != expected) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
