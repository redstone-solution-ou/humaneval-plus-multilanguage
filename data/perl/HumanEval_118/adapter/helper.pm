sub show {
    my ($v) = @_;
    return 'undef' unless defined $v;
    return ref($v) if ref $v;
    my $s = $v;
    $s =~ s/([^\x20-\x7e]|["\\])/sprintf('\\x{%x}', ord($1))/ge;
    return "\"$s\"";
}

sub check {
    my ($c, $word, $expected) = @_;
    my $got = Solution::get_closest_vowel($word);
    if (!defined($got) || ref($got) || $got ne $expected) {
        fail("case $c: got " . show($got) . ", expected " . show($expected));
    }
    return;
}
