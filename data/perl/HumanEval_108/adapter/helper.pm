use Math::BigInt;

sub check {
    my ($c, $arr, $expected) = @_;
    my $got;
    my $ok = eval { $got = Solution::count_nums($arr); 1 };
    if (!$ok) {
        my $err = defined $@ ? "$@" : "unknown error";
        chomp $err;
        fail("case $c: died with '$err', expected $expected");
        return;
    }
    if (!defined $got || "$got" ne "$expected") {
        my $shown = defined $got ? "'$got'" : "undef";
        fail("case $c: got $shown, expected $expected");
    }
    return;
}
