sub check {
    my ($c, $arr, $expected) = @_;
    my $shown = '[' . join(', ', @$arr) . ']';
    my $got = eval { Solution::smallest_change($arr) };
    if (my $err = $@) {
        chomp $err;
        fail("case $c: smallest_change($shown) died: $err, expected $expected");
        return;
    }
    my $ok = defined($got) && !ref($got) && $got =~ /\A-?[0-9]+\z/ && $got == $expected;
    if (!$ok) {
        my $got_text = defined($got) ? "'$got'" : 'undef';
        fail("case $c: smallest_change($shown) returned $got_text, expected $expected");
    }
    return;
}
