static boolean close(Double result, double expected) {
    if (result == null) {
        return false;
    }
    double r = result;
    if (r == expected) {
        return true;
    }
    return Double.isFinite(expected)
            && Math.abs(r - expected) <= 1e-06 + 1e-7 * Math.abs(expected);
}

static void check(int c, double[] numbers, double[] expected) {
    List<Double> input = new ArrayList<>();
    for (double x : numbers) {
        input.add(x);
    }
    List<Double> result = Solution.getPositive(input);
    boolean ok = result != null && result.size() == expected.length;
    if (ok) {
        int i = 0;
        for (Double r : result) {
            if (!close(r, expected[i++])) {
                ok = false;
                break;
            }
        }
    }
    if (!ok) {
        throw new AssertionError("case " + c + ": got " + result
                + ", expected " + Arrays.toString(expected));
    }
}
