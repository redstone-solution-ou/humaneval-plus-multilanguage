use Math::BigInt;

sub check {
    my ($c, $n, $expected) = @_;
    my $input = "$n";
    my $got = Solution::is_cube($n);
    if (!!$got ne !!$expected) {
        my $got_text = $got ? "true" : "false";
        my $expected_text = $expected ? "true" : "false";
        fail("case $c: is_cube($input) returned $got_text, expected $expected_text");
    }
    return;
}
