sub check {
    my ($c, $x, $y, $expected) = @_;
    my $got = eval { Solution::choose_num($x, $y) };
    if (my $err = $@) {
        chomp $err;
        fail("case $c: died: $err, expected $expected");
        return;
    }
    if (!defined $got || ref $got || $got !~ /\A-?[0-9]+\z/ || $got != $expected) {
        my $shown = defined $got ? $got : 'undef';
        fail("case $c: got $shown, expected $expected");
    }
    return;
}
