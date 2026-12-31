use Math::BigInt;

sub check {
    my ($c, $operators, $operands, $expected) = @_;
    my $got;
    my $ok = eval { $got = Solution::do_algebra($operators, $operands); 1 };
    if (!$ok) {
        my $error = $@;
        chomp $error;
        fail("case $c: died with '$error', expected $expected");
        return;
    }
    if (!defined $got) {
        fail("case $c: got undef, expected $expected");
        return;
    }
    if ("$got" ne "$expected") {
        fail("case $c: got $got, expected $expected");
    }
    return;
}
