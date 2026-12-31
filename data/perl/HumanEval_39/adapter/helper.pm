sub check {
    my ($c, $n, $expected) = @_;
    my $got = Solution::prime_fib($n);
    if (!defined $got || "$got" ne "$expected") {
        my $shown = defined $got ? "$got" : "undef";
        fail("case $c: prime_fib($n) returned $shown, expected $expected");
    }
    return;
}
