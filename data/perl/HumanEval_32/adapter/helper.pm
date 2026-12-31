use Scalar::Util ();

# Perl adds and multiplies integer-valued numbers as 64-bit integers when the
# result fits. HumanEval+ computes in doubles, so each operand and each result
# is rounded to a double here (the rounding of the exact integer result is the
# result of the operation in doubles).
sub as_double {
    return unpack("d", pack("d", $_[0]));
}

# The sum of the terms xs[i] * x**i, added left to right, in doubles.
sub eval_at {
    my ($xs, $x) = @_;
    my $sum = 0.0;
    for my $i (0 .. $#$xs) {
        my $power = as_double(as_double($x) ** $i);
        my $term  = as_double(as_double($xs->[$i]) * $power);
        $sum = as_double($sum + $term);
    }
    return $sum;
}

sub check {
    my ($c, $xs, $expected) = @_;
    my $got = Solution::find_zero([@$xs]);
    my $is_number = defined($got) && !ref($got) && Scalar::Util::looks_like_number($got);
    if ($is_number) {
        my $x = as_double($got);
        return if abs(eval_at($xs, $x)) <= 1e-4;
        # A steep polynomial can have no double with a small value: accept x
        # when the sign changes between x - d and x + d, with a relative d.
        my $scale = abs($x) > 1.0 ? abs($x) : 1.0;
        my $d     = as_double(1e-6 * $scale);
        my $low   = eval_at($xs, as_double($x - $d));
        my $high  = eval_at($xs, as_double($x + $d));
        return if $low == 0 || $high == 0;
        return if ($low < 0 && $high > 0) || ($low > 0 && $high < 0);
    }
    my $shown = !defined($got) ? "undef" : $is_number ? sprintf("%.17g", $got) : "$got";
    fail("case $c: find_zero returned $shown, which is not a zero of xs (tolerance 1e-4); expected for example "
        . sprintf("%.17g", $expected));
    return;
}
