sub check {
    my ($c, $dict, $expected) = @_;
    my $got = Solution::check_dict_case($dict);
    if (!!$got ne !!$expected) {
        my $got_text = !defined $got ? "undef" : $got ? "true ($got)" : "false";
        my $expected_text = $expected ? "true" : "false";
        fail("case $c: got $got_text, expected $expected_text");
    }
    return;
}
