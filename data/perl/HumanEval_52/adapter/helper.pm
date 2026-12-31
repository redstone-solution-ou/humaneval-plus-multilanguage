sub check {
    my ($c, $numbers, $threshold, $expected) = @_;
    my $got = Solution::below_threshold($numbers, $threshold);
    if (!!$got ne !!$expected) {
        my $got_text      = $got      ? "true" : "false";
        my $expected_text = $expected ? "true" : "false";
        fail("case $c: got $got_text, expected $expected_text");
    }
    return;
}
