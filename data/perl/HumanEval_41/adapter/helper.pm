use Scalar::Util ();

sub check {
    my ($c, $n, $expected) = @_;
    my $result = Solution::car_race_collision($n);
    return if defined $result
        && !ref $result
        && Scalar::Util::looks_like_number($result)
        && $result == $expected;
    my $shown = defined $result ? $result : 'undef';
    fail("case $c: got $shown, expected $expected");
    return;
}
