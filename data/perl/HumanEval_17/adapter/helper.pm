sub format_value {
    my ($value) = @_;
    return 'undef' unless defined $value;
    return '[' . join(', ', map { format_value($_) } @$value) . ']'
        if ref $value eq 'ARRAY';
    return "$value";
}

sub same_list {
    my ($got, $expected) = @_;
    return 0 unless ref $got eq 'ARRAY';
    return 0 unless @$got == @$expected;
    for my $i (0 .. $#$expected) {
        return 0 unless defined $got->[$i];
        return 0 unless $got->[$i] eq $expected->[$i];
    }
    return 1;
}

sub check {
    my ($c, $music_string, $expected) = @_;
    my $got;
    if (!eval { $got = Solution::parse_music($music_string); 1 }) {
        my $error = $@;
        chomp $error;
        fail("case $c: died with '$error', expected " . format_value($expected));
        return;
    }
    if (!same_list($got, $expected)) {
        fail("case $c: got " . format_value($got) . ", expected " . format_value($expected));
    }
    return;
}
