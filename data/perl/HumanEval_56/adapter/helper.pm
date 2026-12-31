sub show_bool {
    my ($value) = @_;
    return 'undef' if !defined $value;
    return ref($value) . ' reference' if ref $value;
    return $value ? "true ('$value')" : "false ('$value')";
}

sub check {
    my ($c, $brackets, $expected) = @_;
    my $result = Solution::correct_bracketing($brackets);
    my $ok = !ref($result) && (!!$result eq !!$expected);
    if (!$ok) {
        fail("case $c: got " . show_bool($result) . ", expected " . show_bool($expected));
    }
    return;
}
