sub show {
    my ($v) = @_;
    return 'undef' unless defined $v;
    return "$v" unless ref($v) eq 'ARRAY';
    return '[' . join(', ', map { show($_) } @$v) . ']';
}

sub same_ints {
    my ($got, $expected) = @_;
    return 0 unless ref($got) eq 'ARRAY';
    return 0 unless @$got == @$expected;
    for my $i (0 .. $#$expected) {
        my $g = $got->[$i];
        return 0 if !defined $g || ref($g);
        return 0 unless "$g" eq "$expected->[$i]";
    }
    return 1;
}

sub check {
    my ($c, $x, $expected) = @_;
    my $input = show($x);
    my $got = eval { Solution::unique_digits($x) };
    if (my $err = $@) {
        chomp $err;
        fail("case $c: unique_digits($input) died: $err, expected " . show($expected));
        return;
    }
    if (!same_ints($got, $expected)) {
        fail("case $c: unique_digits($input) returned " . show($got) . ", expected " . show($expected));
    }
    return;
}
