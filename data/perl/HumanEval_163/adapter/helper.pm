sub show {
    my ($v) = @_;
    return 'undef' unless defined $v;
    return '[' . join(', ', map { show($_) } @$v) . ']' if ref($v) eq 'ARRAY';
    return "$v";
}

sub same_list {
    my ($got, $expected) = @_;
    return 0 unless ref($got) eq 'ARRAY';
    return 0 unless @$got == @$expected;
    for my $i (0 .. $#$expected) {
        my $item = $got->[$i];
        return 0 if !defined($item) || ref($item);
        return 0 unless $item =~ /\A-?[0-9]+\z/;
        return 0 unless $item == $expected->[$i];
    }
    return 1;
}

sub check {
    my ($c, $x, $y, $expected) = @_;
    my $got = eval { Solution::generate_integers($x, $y) };
    if (my $err = $@) {
        chomp $err;
        fail("case $c: died with '$err', expected " . show($expected));
        return;
    }
    if (!same_list($got, $expected)) {
        fail("case $c: got " . show($got) . ", expected " . show($expected));
    }
    return;
}
