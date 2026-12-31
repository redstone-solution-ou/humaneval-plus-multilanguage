use Scalar::Util ();

sub check {
    my ($c, $numbers, $expected) = @_;
    my $got;
    my $ok = eval { $got = Solution::double_the_difference($numbers); 1 };
    if (!$ok) {
        my $err = $@;
        chomp $err;
        fail("case $c: died with: $err, expected $expected");
        return;
    }
    if (!defined $got || ref $got || !Scalar::Util::looks_like_number($got) || $got != $expected) {
        my $shown = defined $got ? $got : 'undef';
        fail("case $c: got $shown, expected $expected");
    }
    return;
}
