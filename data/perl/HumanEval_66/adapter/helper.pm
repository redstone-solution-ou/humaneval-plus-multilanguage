sub check {
    my ($c, $s, $expected) = @_;
    my $got = Solution::digit_sum($s);
    if (!defined $got || $got ne $expected) {
        my $shown = defined $got ? $got : 'undef';
        fail("case $c: got $shown, expected $expected");
    }
    return;
}
