sub check {
    my ($c, $s, $n, $expected) = @_;
    my $got = Solution::fruit_distribution($s, $n);
    if (!defined $got || ref $got || $got !~ /\A-?[0-9]+\z/ || $got != $expected) {
        my $shown = defined $got ? "\"$got\"" : 'undef';
        fail("case $c: got $shown, expected $expected");
    }
    return;
}
