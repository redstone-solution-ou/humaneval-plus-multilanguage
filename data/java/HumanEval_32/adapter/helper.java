static double evaluate(double[] xs, double x) {
    double sum = 0.0;
    for (int i = 0; i < xs.length; i++) {
        sum += xs[i] * Math.pow(x, i);
    }
    return sum;
}

static boolean isRoot(double[] xs, double x) {
    // The comparisons are all false on NaN, thus NaN is rejected.
    if (Math.abs(evaluate(xs, x)) <= 1e-4) {
        return true;
    }
    double d = 1e-6 * Math.max(1.0, Math.abs(x));
    double below = evaluate(xs, x - d);
    double above = evaluate(xs, x + d);
    return below == 0.0 || above == 0.0 || (below < 0.0 && above > 0.0) || (below > 0.0 && above < 0.0);
}

static void check(int c, double[] xs, double expected) {
    double result = Solution.findZero(xs.clone());
    if (!isRoot(xs, result)) {
        throw new AssertionError("case " + c + ": findZero(" + Arrays.toString(xs) + ") returned " + result
                + ", where the value is " + evaluate(xs, result) + " with no sign change within 1e-6 * max(1, |x|)"
                + "; expected a zero such as " + expected);
    }
}
