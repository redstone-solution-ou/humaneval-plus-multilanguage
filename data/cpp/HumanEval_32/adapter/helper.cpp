// Evaluates the sum of xs[i] * x^i as HumanEval+: the terms are added left to
// right, in doubles. The helper never calls a function of the candidate for this.
static double test_evaluate(const std::vector<double>& xs, double x) {
    double sum = 0.0;
    for (std::size_t i = 0; i < xs.size(); ++i) {
        sum += xs[i] * std::pow(x, static_cast<double>(i));
    }
    return sum;
}

static void test_check(int c, const std::vector<double>& xs, double expected) {
    const double result = find_zero(xs);
    const double residual = test_evaluate(xs, result);
    // A NaN residual fails this comparison.
    if (std::abs(residual) <= 1e-4) {
        return;
    }
    // A sign change (or an exact zero) within d of the result is also a root.
    const double d = 1e-6 * std::max(1.0, std::abs(result));
    const double lo = test_evaluate(xs, result - d);
    const double hi = test_evaluate(xs, result + d);
    if (lo == 0.0 || hi == 0.0 || (lo < 0.0 && hi > 0.0) || (lo > 0.0 && hi < 0.0)) {
        return;
    }
    std::cerr.precision(17);
    std::cerr << "case " << c << ": got " << result
              << " with p(x) = " << residual
              << ", expected a zero such as " << expected
              << " (|p(x)| <= 1e-4, or a sign change within 1e-6 * max(1, |x|))"
              << std::endl;
    std::exit(1);
}
