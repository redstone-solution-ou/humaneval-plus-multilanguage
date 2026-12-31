sub show {
    my ($v) = @_;
    return 'undef' unless defined $v;
    if (ref $v eq 'ARRAY') {
        return '[' . join(', ', map { show($_) } @$v) . ']';
    }
    return "$v" if ref $v || $v =~ /\A-?[0-9]+\z/ && !utf8::is_utf8($v) && length($v) < 20 && $v eq $v + 0 && !is_text($v);
    my $s = "$v";
    $s =~ s/([^\x20-\x21\x23-\x5b\x5d-\x7e])/sprintf('\\x{%x}', ord($1))/ge;
    return "\"$s\"";
}

# True when the scalar was created as a string rather than as a number.
sub is_text {
    my ($v) = @_;
    no warnings 'experimental::builtin';
    return !builtin::created_as_number($v);
}

sub same {
    my ($got, $expected) = @_;
    return 0 unless defined $got;
    if (ref $expected eq 'ARRAY') {
        return 0 unless ref $got eq 'ARRAY' && @$got == @$expected;
        for my $i (0 .. $#$expected) {
            my $item = $got->[$i];
            return 0 unless defined $item && !ref $item && $item eq $expected->[$i];
        }
        return 1;
    }
    return 0 if ref $got;
    return $got =~ /\A-?[0-9]+\z/ && $got == $expected ? 1 : 0;
}

sub check {
    my ($c, $txt, $expected) = @_;
    my $got = Solution::split_words($txt);
    return if same($got, $expected);
    fail("case $c: got " . show($got) . ", expected " . show($expected));
    return;
}
