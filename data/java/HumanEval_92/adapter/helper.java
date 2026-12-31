static void check(int c, Number x, Number y, Number z, boolean expected) {
    boolean result = Solution.anyInt(x, y, z);
    if (result != expected) {
        throw new AssertionError("case " + c + ": anyInt(" + x + ", " + y + ", " + z + ") returned "
                + result + ", expected " + expected);
    }
}
