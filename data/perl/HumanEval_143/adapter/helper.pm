sub show {
    my ($v) = @_;
    return 'undef' unless defined $v;
    return ref($v) . ' reference' if ref $v;
    my $s = $v;
    $s =~ s/([^\x20-\x7e]|["\\\$\@])/sprintf('\\x{%x}', ord($1))/ge;
    return "\"$s\"";
}

sub check {
    my ($c, $sentence, $expected) = @_;
    my $got = eval { Solution::words_in_sentence($sentence) };
    if (my $err = $@) {
        fail("case $c: died: $err, expected " . show($expected));
        return;
    }
    if (!defined $got || ref $got || $got ne $expected) {
        fail("case $c: got " . show($got) . ", expected " . show($expected));
    }
    return;
}
