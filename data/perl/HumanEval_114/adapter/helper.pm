use Scalar::Util ();

sub check {
    my ($c, $nums, $expected) = @_;
    my $got = Solution::min_sub_array_sum($nums);
    my $ok = defined($got)
        && !ref($got)
        && Scalar::Util::looks_like_number($got)
        && $got == $expected;
    if (!$ok) {
        my $shown = defined($got) ? $got : 'undef';
        fail("case $c: got $shown, expected $expected");
    }
    return;
}
