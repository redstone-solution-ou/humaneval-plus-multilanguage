sub show_value {
    my ($v) = @_;
    return "undef" if !defined $v;
    return "[" . join(", ", map { show_value($_) } @$v) . "]" if ref($v) eq "ARRAY";
    my $s = "$v";
    $s =~ s/([^\x20-\x7e]|["\\\$\@])/sprintf("\\x{%x}", ord($1))/ge;
    return "\"$s\"";
}

sub same_strings {
    my ($got, $expected) = @_;
    return 0 if ref($got) ne "ARRAY";
    return 0 if @$got != @$expected;
    for my $i (0 .. $#$expected) {
        my $item = $got->[$i];
        return 0 if !defined $item || ref($item);
        return 0 if $item ne $expected->[$i];
    }
    return 1;
}

sub check {
    my ($c, $strings, $substring, $expected) = @_;
    my $got = eval { Solution::filter_by_substring($strings, $substring) };
    if (my $err = $@) {
        chomp $err;
        fail("case $c: died: $err, expected " . show_value($expected));
        return;
    }
    if (!same_strings($got, $expected)) {
        fail("case $c: got " . show_value($got) . ", expected " . show_value($expected));
    }
    return;
}
