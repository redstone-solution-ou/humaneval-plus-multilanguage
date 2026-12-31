function test_evaluate(array $xs, float $x): float
{
    // Adds the terms left to right, in doubles.
    $sum = 0.0;
    foreach ($xs as $i => $coeff) {
        $sum += $coeff * $x ** $i;
    }

    return $sum;
}

function test_is_root(array $xs, float $x): bool
{
    if (!is_finite($x)) {
        return false;
    }
    if (abs(test_evaluate($xs, $x)) <= 1e-4) {
        return true;
    }

    // A sign change (or a zero) within d of x also shows a root.
    $d = 1e-6 * max(1.0, abs($x));
    $low = test_evaluate($xs, $x - $d);
    $high = test_evaluate($xs, $x + $d);
    if (is_nan($low) || is_nan($high)) {
        return false;
    }

    return $low == 0.0 || $high == 0.0 || ($low < 0.0) !== ($high < 0.0);
}

function test_check(int $c, array $xs, float $expected): void
{
    $result = find_zero($xs);
    if (!test_is_root($xs, $result)) {
        fwrite(
            STDERR,
            "case $c: got " . var_export($result, true)
                . " where the value of the sum is "
                . var_export(test_evaluate($xs, $result), true)
                . ", expected a zero such as " . var_export($expected, true) . "\n"
        );
        exit(1);
    }
}
