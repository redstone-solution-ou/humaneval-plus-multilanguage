sub show {
    my ($value) = @_;
    return 'undef' unless defined $value;
    return "$value" unless ref $value eq 'ARRAY';
    return '[' . join(', ', map { show($_) } @$value) . ']';
}

sub same_list {
    my ($got, $expected) = @_;
    return 0 unless ref $got eq 'ARRAY' && @$got == @$expected;
    for my $i (0 .. $#$expected) {
        my $item = $got->[$i];
        return 0 if !defined $item || ref $item;
        return 0 unless $item =~ /\A-?[0-9]+\z/ && $item == $expected->[$i];
    }
    return 1;
}

sub check {
    my ($c, $list, $expected) = @_;
    my $got = eval { Solution::strange_sort_list($list) };
    if (my $error = $@) {
        chomp $error;
        fail("case $c: died: $error, expected " . show($expected));
        return;
    }
    if (!same_list($got, $expected)) {
        fail("case $c: got " . show($got) . ", expected " . show($expected));
    }
    return;
}
