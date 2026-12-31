use Math::BigInt;

sub check {
    my ($c, $lst, $expected) = @_;
    my $got = Solution::sum_squares($lst);
    my $got_text = defined $got ? "$got" : "undef";
    my $expected_text = "$expected";
    if ($got_text ne $expected_text) {
        fail("case $c: got $got_text, expected $expected_text");
    }
    return;
}
