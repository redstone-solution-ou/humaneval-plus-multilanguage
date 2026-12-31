use Scalar::Util ();

sub float_close {
    my ($got, $expected) = @_;
    return 0 if !defined $got || ref $got || !Scalar::Util::looks_like_number($got);
    return 1 if $got == $expected;
    # NaN matches only NaN.
    return $got != $got ? 1 : 0 if $expected != $expected;
    # An infinite value matches only itself, which is handled above.
    return 0 if abs($expected) == 9**9**9;
    return abs($got - $expected) <= 1e-06 + 1e-7 * abs($expected) ? 1 : 0;
}

sub check {
    my ($c, $base, $height, $expected) = @_;
    my $got;
    if (!eval { $got = Solution::triangle_area($base, $height); 1 }) {
        my $error = $@;
        chomp $error;
        fail("case $c: died with '$error', expected $expected");
        return;
    }
    if (!float_close($got, $expected)) {
        my $shown = defined $got ? $got : 'undef';
        fail("case $c: got $shown, expected $expected");
    }
    return;
}
