sub show_bool {
    my ($value) = @_;
    return 'undef' unless defined $value;
    return "a reference ($value)" if ref $value;
    return $value ? "true ($value)" : "false ('$value')";
}

sub check {
    my ($c, $x, $n, $expected) = @_;
    my $result = Solution::simplify($x, $n);
    if (ref $result || !!$result ne !!$expected) {
        fail("case $c: simplify(\"$x\", \"$n\") returned " . show_bool($result)
            . ", expected " . ($expected ? 'true' : 'false'));
    }
    return;
}
