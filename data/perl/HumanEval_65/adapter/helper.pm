sub check {
    my ($c, $x, $shift, $expected) = @_;
    my $got;
    my $ok = eval { $got = Solution::circular_shift($x, $shift); 1 };
    if (!$ok) {
        my $err = defined $@ ? "$@" : "unknown error";
        chomp $err;
        fail("case $c: died with '$err', expected \"$expected\"");
        return;
    }
    if (!defined $got || ref $got || $got ne $expected) {
        my $shown = defined $got ? "\"$got\"" : "undef";
        fail("case $c: got $shown, expected \"$expected\"");
    }
    return;
}
