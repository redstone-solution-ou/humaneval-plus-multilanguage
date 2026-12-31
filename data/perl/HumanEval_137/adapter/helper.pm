sub is_number {
    my ($v) = @_;
    no warnings;
    return defined($v) && !ref($v) && builtin::created_as_number($v);
}

sub show {
    my ($v) = @_;
    return 'undef' if !defined $v;
    return "$v" if ref($v) || is_number($v);
    return "\"$v\"";
}

# $kind is the type of the expected value: "undef", "str", "int" or "float".
sub matches {
    my ($got, $kind, $expected) = @_;
    return !defined $got if $kind eq 'undef';
    return 0 if !defined($got) || ref($got);
    if ($kind eq 'str') {
        return !is_number($got) && $got eq $expected;
    }
    return 0 if !is_number($got);
    return 1 if $got == $expected;
    return 0 if $kind eq 'int';
    return 0 if abs($expected) == 9**9**9 || abs($got) == 9**9**9;
    return abs($got - $expected) <= 1e-06 + 1e-7 * abs($expected);
}

sub check {
    my ($c, $x, $y, $kind, $expected) = @_;
    my $got = Solution::compare_one($x, $y);
    if (!matches($got, $kind, $expected)) {
        fail("case $c: got " . show($got) . ", expected " . show($expected));
    }
    return;
}
