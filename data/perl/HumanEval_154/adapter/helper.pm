sub check {
    my ($c, $word, $pattern, $expected) = @_;
    my $got = Solution::cycpattern_check($word, $pattern);
    if (!!$got ne !!$expected) {
        my $got_text      = $got      ? "true" : "false";
        my $expected_text = $expected ? "true" : "false";
        fail("case $c: got $got_text, expected $expected_text");
    }
    return;
}
