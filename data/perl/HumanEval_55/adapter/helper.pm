use Scalar::Util ();

sub check {
    my ($c, $n, $expected) = @_;
    my $got = Solution::fib($n);
    return if Scalar::Util::looks_like_number($got) && $got == $expected;
    my $shown = defined $got ? $got : 'undef';
    fail("case $c: fib($n) returned $shown, expected $expected");
    return;
}
