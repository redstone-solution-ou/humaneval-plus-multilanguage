sub show {
    my ($v) = @_;
    return 'undef' unless defined $v;
    return '[' . join(', ', map { show($_) } @$v) . ']' if ref($v) eq 'ARRAY';
    return "$v";
}

sub same_ints {
    my ($got, $expected) = @_;
    return 0 unless ref($got) eq 'ARRAY';
    return 0 unless @$got == @$expected;
    for my $i (0 .. $#$expected) {
        my $g = $got->[$i];
        return 0 if !defined $g || ref($g);
        return 0 unless "$g" =~ /\A-?[0-9]+\z/;
        return 0 unless $g == $expected->[$i];
    }
    return 1;
}

sub check {
    my ($c, $number, $need, $remaining, $expected) = @_;
    my $got = eval { Solution::eat($number, $need, $remaining) };
    if (my $err = $@) {
        chomp $err;
        fail("case $c: died: $err, expected " . show($expected));
        return;
    }
    if (!same_ints($got, $expected)) {
        fail("case $c: got " . show($got) . ", expected " . show($expected));
    }
    return;
}
