sub check {
    my ($c, $lst, $expected) = @_;
    my $got;
    if (!eval { $got = Solution::skjkasdkd($lst); 1 }) {
        my $err = $@;
        chomp $err;
        fail("case $c: died with '$err', expected $expected");
        return;
    }
    return if defined $got && !ref $got && "$got" eq "$expected";
    my $shown = defined $got ? "$got" : 'undef';
    fail("case $c: got $shown, expected $expected");
    return;
}
