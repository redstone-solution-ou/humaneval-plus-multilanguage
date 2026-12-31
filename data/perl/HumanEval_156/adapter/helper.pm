sub check {
    my ($c, $number, $expected) = @_;
    my $got = Solution::int_to_mini_roman($number);
    if (!defined $got || ref $got || $got ne $expected) {
        my $shown = defined $got ? "\"$got\"" : 'undef';
        fail("case $c: got $shown, expected \"$expected\"");
    }
    return;
}
