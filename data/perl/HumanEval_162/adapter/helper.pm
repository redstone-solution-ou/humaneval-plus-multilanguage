sub show {
    my ($value) = @_;
    return defined $value ? "\"$value\"" : 'undef';
}

sub check {
    my ($c, $text, $expected) = @_;
    my $got = Solution::string_to_md5($text);
    my $same = defined $expected
        ? (defined $got && !ref $got && $got eq $expected)
        : !defined $got;
    if (!$same) {
        fail("case $c: got " . show($got) . ", expected " . show($expected));
    }
    return;
}
