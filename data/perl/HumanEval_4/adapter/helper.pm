sub is_close {
    my ($got, $expected) = @_;
    return 0 if !defined $got || ref $got;
    return 0 if $got !~ /\A\s*[-+]?(?:(?:[0-9]+\.?[0-9]*|\.[0-9]+)(?:[eE][-+]?[0-9]+)?|inf(?:inity)?|nan)\s*\z/i;
    my $got_nan      = $got != $got;
    my $expected_nan = $expected != $expected;
    return $got_nan && $expected_nan ? 1 : 0 if $got_nan || $expected_nan;
    return 1 if $got == $expected;
    my $inf = 9**9**9;
    return 0 if abs($got) == $inf || abs($expected) == $inf;
    return abs($got - $expected) <= 1e-06 + 1e-7 * abs($expected) ? 1 : 0;
}

sub check {
    my ($c, $numbers, $expected) = @_;
    my $got = eval { Solution::mean_absolute_deviation($numbers) };
    if (my $error = $@) {
        chomp $error;
        fail("case $c: died with $error, expected $expected");
        return;
    }
    if (!is_close($got, $expected)) {
        my $shown = defined $got ? $got : 'undef';
        fail("case $c: got $shown, expected $expected");
    }
    return;
}
