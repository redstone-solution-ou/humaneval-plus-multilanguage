sub show {
    my ($value) = @_;
    return defined $value ? "$value" : 'undef';
}

sub check {
    my ($c, $numbers, $expected) = @_;
    my $got = Solution::next_smallest($numbers);
    my $ok = defined $expected
        ? (defined $got && !ref $got && $got eq $expected)
        : !defined $got;
    if (!$ok) {
        fail("case $c: got " . show($got) . ", expected " . show($expected));
    }
    return;
}
