sub check {
    my ($c, $x, $y, $expected) = @_;
    my $result = Solution::multiply($x, $y);
    return if defined $result && !ref $result && "$result" eq "$expected";
    my $shown = defined $result ? $result : 'undef';
    fail("case $c: multiply($x, $y) returned $shown, expected $expected");
    return;
}
