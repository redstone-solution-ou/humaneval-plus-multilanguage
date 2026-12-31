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
        return 0 unless defined $g && !ref($g) && $g =~ /\A-?[0-9]+\z/;
        return 0 unless $g == $expected->[$i];
    }
    return 1;
}

sub check {
    my ($c, $game, $guess, $expected) = @_;
    my $got = eval { Solution::compare($game, $guess) };
    if (my $err = $@) {
        chomp $err;
        fail("case $c: died with: $err, expected " . show($expected));
        return;
    }
    if (!same_ints($got, $expected)) {
        fail("case $c: got " . show($got) . ", expected " . show($expected));
    }
    return;
}
