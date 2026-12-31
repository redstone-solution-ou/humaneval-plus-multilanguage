sub check {
    my ($c, $string, $substring, $expected) = @_;
    my $got = Solution::how_many_times($string, $substring);
    if (!defined $got || ref $got || $got ne $expected) {
        my $shown = defined $got ? $got : 'undef';
        fail("case $c: got $shown, expected $expected");
    }
    return;
}
