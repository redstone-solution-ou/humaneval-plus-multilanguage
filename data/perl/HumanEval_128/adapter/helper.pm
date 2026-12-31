sub show {
    my ($v) = @_;
    return defined $v ? "$v" : "undef";
}

sub same_int {
    my ($got, $expected) = @_;
    return !defined $got if !defined $expected;
    return 0 if !defined $got || ref $got;
    return 0 if $got !~ /\A-?[0-9]+\z/;
    return $got == $expected;
}

sub check {
    my ($c, $arr, $expected) = @_;
    my $input = join ", ", @$arr;
    my $got;
    if (!eval { $got = Solution::prod_signs($arr); 1 }) {
        my $err = $@;
        fail("case $c: prod_signs([$input]) died: $err, expected " . show($expected));
        return;
    }
    if (!same_int($got, $expected)) {
        fail("case $c: prod_signs([$input]) returned " . show($got) . ", expected " . show($expected));
    }
    return;
}
