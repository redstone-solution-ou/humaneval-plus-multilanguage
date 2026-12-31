use Math::BigInt;

sub check {
    my ($c, $n, $expected) = @_;
    my $got = Solution::starts_one_ends($n);
    my $got_str = defined $got ? "$got" : 'undef';
    my $expected_str = $expected->bstr();
    if ($got_str ne $expected_str) {
        fail("case $c: got $got_str, expected $expected_str");
    }
    return;
}
