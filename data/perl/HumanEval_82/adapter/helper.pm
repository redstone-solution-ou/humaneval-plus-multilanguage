sub check {
    my ($c, $string, $expected) = @_;
    my $got = Solution::prime_length($string);
    # Any Perl true or false value is a valid boolean result.
    if (!!$got ne !!$expected) {
        my $got_text      = $got      ? "true" : "false";
        my $expected_text = $expected ? "true" : "false";
        fail("case $c: got $got_text, expected $expected_text");
    }
    return;
}
