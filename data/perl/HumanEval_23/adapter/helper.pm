sub check {
    my ($c, $string, $expected) = @_;
    my $result = eval { Solution::strlen($string) };
    if (my $err = $@) {
        chomp $err;
        fail("case $c: died with: $err, expected $expected");
        return;
    }
    if (!defined $result) {
        fail("case $c: got undef, expected $expected");
        return;
    }
    if (ref $result || $result !~ /\A-?[0-9]+\z/ || $result != $expected) {
        fail("case $c: got $result, expected $expected");
    }
    return;
}
