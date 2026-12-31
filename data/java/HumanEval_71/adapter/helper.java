static void check(int c, double sideA, double sideB, double sideC, double expected) {
    double result = Solution.triangleArea(sideA, sideB, sideC);
    if (!(Math.abs(result - expected) <= 1e-06 + 1e-7 * Math.abs(expected))) {
        throw new AssertionError("case " + c + ": got " + result + ", expected " + expected);
    }
}
