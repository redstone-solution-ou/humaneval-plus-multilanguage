use Math::BigInt;

sub check {
    my ($c, $x, $n, $expected) = @_;
    my $got = Solution::is_simple_power($x, $n);
    if (!!$got ne !!$expected) {
        my $got_text      = $got      ? "true" : "false";
        my $expected_text = $expected ? "true" : "false";
        fail("case $c: got $got_text, expected $expected_text");
    }
    return;
}
