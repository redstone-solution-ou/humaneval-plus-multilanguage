sub check {
    my ($c, $interval1, $interval2, $expected) = @_;
    my $got;
    my $ok = eval {
        $got = Solution::intersection($interval1, $interval2);
        1;
    };
    if (!$ok) {
        my $err = defined $@ ? "$@" : "unknown error";
        $err =~ s/\s+\z//;
        fail("case $c: died with \"$err\", expected \"$expected\"");
        return;
    }
    if (!defined $got || ref $got || $got ne $expected) {
        my $shown = defined $got ? "\"$got\"" : "undef";
        fail("case $c: got $shown, expected \"$expected\"");
    }
    return;
}
