sub check {
    my ($c, $numbers, $expected) = @_;
    my $got = Solution::pairs_sum_to_zero($numbers);
    if (!!$got ne !!$expected) {
        my $got_text      = defined $got ? ($got ? "true ($got)" : "false ($got)") : "undef";
        my $expected_text = $expected ? "true" : "false";
        fail("case $c: got $got_text, expected $expected_text");
    }
    return;
}
