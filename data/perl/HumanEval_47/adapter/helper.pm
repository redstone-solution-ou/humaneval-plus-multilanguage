use Scalar::Util qw(looks_like_number);

sub check {
    my ($c, $numbers, $expected) = @_;
    my $got;
    if (!eval { $got = Solution::median($numbers); 1 }) {
        my $err = $@;
        chomp $err;
        fail("case $c: died with '$err', expected $expected");
        return;
    }
    return if defined $got
        && !ref $got
        && looks_like_number($got)
        && abs($got - $expected) <= 1e-06 + 1e-7 * abs($expected);
    my $shown = defined $got ? "$got" : 'undef';
    fail("case $c: got $shown, expected $expected");
    return;
}
