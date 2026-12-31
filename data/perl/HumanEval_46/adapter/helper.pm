use Math::BigInt;

sub check {
    my ($c, $n, $expected) = @_;
    my $got = Solution::fib4($n);
    my $got_text = defined $got ? "$got" : "undef";
    my $expected_text = "$expected";
    if ($got_text ne $expected_text) {
        fail("case $c: fib4($n) returned $got_text, expected $expected_text");
    }
    return;
}
