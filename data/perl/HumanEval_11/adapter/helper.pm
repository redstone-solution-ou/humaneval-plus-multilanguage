sub show {
    my ($v) = @_;
    return defined $v ? "\"$v\"" : 'undef';
}

sub check {
    my ($c, $x, $y, $expected) = @_;
    my $result = Solution::string_xor($x, $y);
    if (!defined $result || ref $result || $result ne $expected) {
        fail("case $c: got " . show($result) . ", expected " . show($expected));
    }
    return;
}
