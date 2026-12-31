sub show {
    my ($v) = @_;
    return 'undef' unless defined $v;
    return '[' . join(', ', map { show($_) } @$v) . ']' if ref($v) eq 'ARRAY';
    return "$v";
}

sub same_ints {
    my ($got, $expected) = @_;
    return 0 unless ref($got) eq 'ARRAY' && @$got == @$expected;
    for my $i (0 .. $#$expected) {
        my $g = $got->[$i];
        return 0 if !defined $g || ref $g;
        return 0 unless $g =~ /\A-?[0-9]+\z/ && $g == $expected->[$i];
    }
    return 1;
}

sub check {
    my ($c, $n, $expected) = @_;
    my $got = eval { Solution::make_a_pile($n) };
    if (my $err = $@) {
        chomp $err;
        fail("case $c: died: $err, expected " . show($expected));
        return;
    }
    return if same_ints($got, $expected);
    fail("case $c: got " . show($got) . ", expected " . show($expected));
    return;
}
