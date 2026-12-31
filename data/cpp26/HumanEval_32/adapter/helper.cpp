// The sum of the terms xs[i] * x^i, added left to right in doubles, as HumanEval+.
static double test_eval(const std::vector<std::int64_t>& xs, double x) {
    double sum = 0.0;
    for (std::size_t i = 0; i < xs.size(); ++i) {
        sum += static_cast<double>(xs[i]) * std::pow(x, static_cast<double>(i));
    }
    return sum;
}

static void test_check(int c, const std::vector<std::int64_t>& xs, double expected) {
    const double actual = find_zero(xs);
    const double residual = test_eval(xs, actual);
    // The negated comparison also rejects NaN.
    if (std::abs(residual) <= 1e-4) {
        return;
    }
    // A zero within d of the result: the values at x - d and x + d have
    // opposite signs, or one of them is 0.
    if (std::isfinite(actual)) {
        const double d = 1e-6 * std::max(1.0, std::abs(actual));
        const double below = test_eval(xs, actual - d);
        const double above = test_eval(xs, actual + d);
        if (below == 0.0 || above == 0.0 || (below < 0.0 && above > 0.0) || (below > 0.0 && above < 0.0)) {
            return;
        }
    }
    std::cerr << "case " << c << ": "
              << std::format("got {} with a value of {} at this point, expected a zero such as {}",
                             actual, residual, expected)
              << std::endl;
    std::exit(1);
}
