sub show_str {
    my ($s) = @_;
    return 'undef' unless defined $s;
    return ref($s) . ' reference' if ref $s;
    my $out = '';
    for my $ch (split //, $s) {
        my $o = ord $ch;
        if ($ch eq '"' || $ch eq '\\' || $ch eq '$' || $ch eq '@') {
            $out .= '\\' . $ch;
        }
        elsif ($o >= 32 && $o < 127) {
            $out .= $ch;
        }
        else {
            $out .= sprintf '\\x{%x}', $o;
        }
    }
    return '"' . $out . '"';
}

sub show_list {
    my ($v) = @_;
    return show_str($v) unless ref($v) eq 'ARRAY';
    return '[' . join(', ', map { show_str($_) } @$v) . ']';
}

sub same_list {
    my ($got, $expected) = @_;
    return 0 unless ref($got) eq 'ARRAY';
    return 0 unless @$got == @$expected;
    for my $i (0 .. $#$expected) {
        my $g = $got->[$i];
        return 0 if !defined($g) || ref($g);
        return 0 if $g ne $expected->[$i];
    }
    return 1;
}

sub check {
    my ($c, $string, $expected) = @_;
    my $got = eval { Solution::all_prefixes($string) };
    if (my $err = $@) {
        chomp $err;
        fail("case $c: died with " . show_str("$err") . ", expected " . show_list($expected));
        return;
    }
    if (!same_list($got, $expected)) {
        fail("case $c: got " . show_list($got) . ", expected " . show_list($expected));
    }
    return;
}
