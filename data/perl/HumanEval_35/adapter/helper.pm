use Scalar::Util ();

sub same_number {
    my ($got, $expected) = @_;
    return 0 if !defined $got || ref $got || !Scalar::Util::looks_like_number($got);
    return 1 if $got == $expected;
    return abs($got - $expected) <= 1e-06 + 1e-7 * abs($expected) ? 1 : 0;
}

sub check {
    my ($c, $numbers, $expected) = @_;
    my $got;
    if (!eval { $got = Solution::max_element($numbers); 1 }) {
        my $err = $@;
        chomp $err;
        fail("case $c: died with: $err, expected $expected");
        return;
    }
    if (!same_number($got, $expected)) {
        my $shown = defined $got ? $got : 'undef';
        fail("case $c: got $shown, expected $expected");
    }
    return;
}
