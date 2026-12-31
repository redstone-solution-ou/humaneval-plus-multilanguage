sub check {
    my ($c, $s, $expected) = @_;
    my $got = Solution::count_upper($s);
    return if defined($got) && !ref($got) && $got eq $expected;
    my $shown = defined($got) ? "'$got'" : 'undef';
    fail("case $c: got $shown, expected $expected");
    return;
}
