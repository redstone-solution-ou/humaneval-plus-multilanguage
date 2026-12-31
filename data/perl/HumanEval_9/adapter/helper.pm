sub show {
    my ($v) = @_;
    return 'undef' if !defined $v;
    return '[' . join(', ', map { show($_) } @$v) . ']' if ref $v eq 'ARRAY';
    return "$v";
}

sub same_ints {
    my ($got, $expected) = @_;
    return 0 if ref $got ne 'ARRAY' || @$got != @$expected;
    for my $i (0 .. $#$expected) {
        my $g = $got->[$i];
        return 0 if !defined $g || ref $g;
        return 0 if $g !~ /\A-?[0-9]+\z/ || $g != $expected->[$i];
    }
    return 1;
}

sub check {
    my ($c, $numbers, $expected) = @_;
    my $input = show($numbers);
    my $got = eval { Solution::rolling_max($numbers) };
    if (my $err = $@) {
        chomp $err;
        fail("case $c: rolling_max($input) died: $err, expected " . show($expected));
        return;
    }
    if (!same_ints($got, $expected)) {
        fail("case $c: rolling_max($input) returned " . show($got) . ", expected " . show($expected));
    }
    return;
}
