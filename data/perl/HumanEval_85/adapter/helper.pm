sub show {
    my ($v) = @_;
    return defined $v ? "$v" : 'undef';
}

sub check {
    my ($c, $lst, $expected) = @_;
    my $result = eval { Solution::add($lst) };
    if (my $err = $@) {
        chomp $err;
        fail("case $c: died: $err, expected " . show($expected));
        return;
    }
    if (!defined $result || ref $result || $result !~ /\A-?[0-9]+\z/ || $result != $expected) {
        fail("case $c: got " . show($result) . ", expected " . show($expected));
    }
    return;
}
