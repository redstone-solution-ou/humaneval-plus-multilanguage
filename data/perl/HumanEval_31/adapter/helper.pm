sub check {
    my ($c, $n, $expected) = @_;
    my $got = Solution::is_prime($n);
    # Any Perl true or false value is a valid boolean result.
    if (!!$got ne !!$expected) {
        my $shown = defined $got ? "'$got'" : 'undef';
        my $want  = $expected ? 'true' : 'false';
        fail("case $c: is_prime($n) returned $shown, expected $want");
    }
    return;
}
