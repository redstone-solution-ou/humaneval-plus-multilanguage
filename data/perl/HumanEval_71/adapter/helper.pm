use Scalar::Util ();

sub check {
    my ($c, $x, $y, $z, $expected) = @_;
    my $got;
    if (!eval { $got = Solution::triangle_area($x, $y, $z); 1 }) {
        my $err = $@;
        chomp $err;
        fail("case $c: died: $err, expected $expected");
        return;
    }
    my $ok = defined($got)
        && !ref($got)
        && Scalar::Util::looks_like_number($got)
        && abs($got - $expected) <= 1e-06 + 1e-7 * abs($expected);
    if (!$ok) {
        my $shown = defined($got) ? $got : 'undef';
        fail("case $c: got $shown, expected $expected");
    }
    return;
}
