sub check {
    my ($c, $n, $expected) = @_;
    my $result = eval { Solution::solve($n) };
    if (my $err = $@) {
        chomp $err;
        fail("case $c: died: $err, expected \"$expected\"");
        return;
    }
    if (!defined $result) {
        fail("case $c: got undef, expected \"$expected\"");
        return;
    }
    if (ref $result || $result ne $expected) {
        fail("case $c: got \"$result\", expected \"$expected\"");
    }
    return;
}
