sub check {
    my ($c, $numbers, $expected) = @_;
    my $got = Solution::monotonic($numbers);
    if (!!$got ne !!$expected) {
        my $shown = !defined $got ? 'undef' : $got ? "true ($got)" : "false ('$got')";
        my $wanted = $expected ? 'true' : 'false';
        fail("case $c: got $shown, expected $wanted");
    }
    return;
}
