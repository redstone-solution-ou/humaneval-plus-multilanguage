sub check {
    my ($c, $n, $expected) = @_;
    my $got = eval { Solution::largest_prime_factor($n) };
    if (my $err = $@) {
        chomp $err;
        fail("case $c: died: $err, expected $expected");
        return;
    }
    if (!defined $got) {
        fail("case $c: got undef, expected $expected");
        return;
    }
    if (ref $got || $got !~ /\A-?[0-9]+\z/ || $got != $expected) {
        fail("case $c: got $got, expected $expected");
    }
    return;
}
