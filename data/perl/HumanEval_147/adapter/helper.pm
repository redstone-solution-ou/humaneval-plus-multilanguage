sub check {
    my ($c, $n, $expected) = @_;
    my $got;
    if (!eval { $got = Solution::get_max_triples($n); 1 }) {
        my $err = $@;
        chomp $err;
        fail("case $c: died: $err, expected $expected");
        return;
    }
    if (!defined $got || "$got" ne "$expected") {
        my $shown = defined $got ? "'$got'" : 'undef';
        fail("case $c: got $shown, expected $expected");
    }
    return;
}
