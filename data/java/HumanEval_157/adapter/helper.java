static void check(int c, double sideA, double sideB, double sideC, boolean expected) {
    boolean result = Solution.rightAngleTriangle(sideA, sideB, sideC);
    if (result != expected) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
