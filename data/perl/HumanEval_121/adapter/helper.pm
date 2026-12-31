sub show {
    my ($value) = @_;
    return defined $value ? "$value" : "undef";
}

sub check {
    my ($c, $lst, $expected) = @_;
    my $result = eval { Solution::solution($lst) };
    if (my $error = $@) {
        chomp $error;
        fail("case $c: died: $error, expected " . show($expected));
        return;
    }
    if (!defined $result || ref $result || $result !~ /\A-?[0-9]+\z/ || $result != $expected) {
        fail("case $c: got " . show($result) . ", expected " . show($expected));
    }
    return;
}
