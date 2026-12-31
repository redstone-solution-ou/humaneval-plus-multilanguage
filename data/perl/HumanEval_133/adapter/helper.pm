use Scalar::Util ();

sub check {
    my ($c, $numbers, $expected) = @_;
    my $result;
    if (!eval { $result = Solution::sum_squares($numbers); 1 }) {
        my $error = $@;
        chomp $error;
        fail("case $c: died with '$error', expected $expected");
        return;
    }
    if (!defined $result
        || ref $result
        || !Scalar::Util::looks_like_number($result)
        || $result != $expected)
    {
        my $got = defined $result ? "$result" : 'undef';
        fail("case $c: got $got, expected $expected");
    }
    return;
}
