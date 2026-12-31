sub check {
    my ($c, $n, $expected) = @_;
    my $got = eval { Solution::string_sequence($n) };
    if (my $err = $@) {
        chomp $err;
        fail("case $c: died with '$err', expected '$expected'");
        return;
    }
    if (!defined $got) {
        fail("case $c: got undef, expected '$expected'");
        return;
    }
    if (ref $got || $got ne $expected) {
        fail("case $c: got '$got', expected '$expected'");
    }
    return;
}
