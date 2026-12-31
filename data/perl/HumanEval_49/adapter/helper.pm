sub check {
    my ($c, $n, $p, $expected) = @_;
    my $got = Solution::modp($n, $p);
    if (!defined $got || "$got" ne "$expected") {
        my $shown = defined $got ? "$got" : "undef";
        fail("case $c: modp($n, $p) returned $shown, expected $expected");
    }
    return;
}
