sub show {
    my ($s) = @_;
    return 'undef' unless defined $s;
    return 'a reference (' . ref($s) . ')' if ref $s;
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

sub check {
    my ($c, $text, $expected) = @_;
    my $result = eval { Solution::remove_vowels($text) };
    if (my $err = $@) {
        fail("case $c: died: " . show("$err") . ", expected " . show($expected));
        return;
    }
    if (!defined $result || ref $result || $result ne $expected) {
        fail("case $c: got " . show($result) . ", expected " . show($expected));
    }
    return;
}
