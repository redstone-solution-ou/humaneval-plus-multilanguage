use Math::BigInt;

sub check {
    my ($c, $x, $y, $expected) = @_;
    my $got;
    my $ok = eval { $got = Solution::add($x, $y); 1 };
    if (!$ok) {
        my $err = defined $@ ? "$@" : "unknown error";
        chomp $err;
        fail("case $c: died with '$err', expected $expected");
        return;
    }
    # Compare the decimal strings, so that no precision is lost.
    if (!defined $got || "$got" ne "$expected") {
        my $shown = defined $got ? "$got" : "undef";
        fail("case $c: got $shown, expected $expected");
    }
    return;
}
