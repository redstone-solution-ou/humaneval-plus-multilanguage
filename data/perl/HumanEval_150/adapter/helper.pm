sub check {
    my ($c, $n, $x, $y, $expected) = @_;
    my $result = eval { Solution::x_or_y($n, $x, $y) };
    if (my $err = $@) {
        chomp $err;
        fail("case $c: x_or_y($n, $x, $y) died: $err, expected $expected");
        return;
    }
    if (!defined $result) {
        fail("case $c: x_or_y($n, $x, $y) returned undef, expected $expected");
        return;
    }
    if (ref $result || $result !~ /\A-?[0-9]+\z/ || $result != $expected) {
        fail("case $c: x_or_y($n, $x, $y) returned $result, expected $expected");
    }
    return;
}
