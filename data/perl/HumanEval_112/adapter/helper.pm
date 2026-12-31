sub show_str {
    my ($v) = @_;
    return 'undef' unless defined $v;
    return "$v" if ref $v;
    $v =~ s/([^\x20-\x7e]|["\\\$\@])/sprintf('\\x{%x}', ord($1))/ge;
    return "\"$v\"";
}

sub show_result {
    my ($v) = @_;
    return show_str($v) unless ref $v eq 'ARRAY';
    return '[' . join(', ', map { show_str($_) } @$v) . ']' unless @$v == 2;
    return '[' . show_str($v->[0]) . ', ' . ($v->[1] ? 'true' : 'false') . ']';
}

sub check {
    my ($c, $s, $chars, $expected) = @_;
    my $result = Solution::reverse_delete($s, $chars);
    my $ok = ref $result eq 'ARRAY'
        && @$result == 2
        && defined $result->[0]
        && !ref $result->[0]
        && $result->[0] eq $expected->[0]
        && !ref $result->[1]
        && !!$result->[1] eq !!$expected->[1];
    if (!$ok) {
        fail("case $c: got " . show_result($result) . ", expected " . show_result($expected));
    }
    return;
}
