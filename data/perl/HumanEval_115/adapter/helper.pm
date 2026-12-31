sub check {
    my ($c, $grid, $capacity, $expected) = @_;
    my $result = eval { Solution::max_fill($grid, $capacity) };
    if (my $err = $@) {
        chomp $err;
        fail("case $c: died with $err, expected $expected");
        return;
    }
    my $shown = defined $result ? "$result" : 'undef';
    if (!defined $result || ref $result || $shown ne "$expected") {
        fail("case $c: got $shown, expected $expected");
    }
    return;
}
