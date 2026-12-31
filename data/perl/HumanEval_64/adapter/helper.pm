sub check {
    my ($c, $s, $expected) = @_;
    my $got;
    if (!eval { $got = Solution::vowels_count($s); 1 }) {
        my $err = $@;
        chomp $err;
        fail("case $c: died with '$err', expected $expected");
        return;
    }
    if (!defined $got || ref $got || $got ne $expected) {
        my $shown = defined $got ? "'$got'" : 'undef';
        fail("case $c: got $shown, expected $expected");
    }
    return;
}
