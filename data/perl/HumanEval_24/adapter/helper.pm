sub show {
    my ($value) = @_;
    return 'undef' unless defined $value;
    return ref($value) ? "$value" : "'$value'";
}

sub check {
    my ($c, $n, $expected) = @_;
    my $result = eval { Solution::largest_divisor($n) };
    if (my $error = $@) {
        chomp $error;
        fail("case $c: died: $error, expected " . show($expected));
        return;
    }
    if (!defined($result) || ref($result) || $result !~ /\A-?[0-9]+\z/ || $result != $expected) {
        fail("case $c: got " . show($result) . ", expected " . show($expected));
    }
    return;
}
