sub show {
    my ($v) = @_;
    return 'undef' unless defined $v;
    if (ref $v eq 'HASH') {
        return '{' . join(', ', map { show($_) . ' => ' . show($v->{$_}) } sort keys %$v) . '}';
    }
    if (ref $v eq 'ARRAY') {
        return '[' . join(', ', map { show($_) } @$v) . ']';
    }
    my $s = "$v";
    return $s if $s =~ /\A-?[0-9]+\z/;
    $s =~ s/([^\x20-\x7e]|["\\\$\@])/sprintf('\\x{%x}', ord($1))/ge;
    return "\"$s\"";
}

sub same_counts {
    my ($got, $expected) = @_;
    return 0 unless ref $got eq 'HASH';
    return 0 unless keys(%$got) == keys(%$expected);
    for my $key (keys %$expected) {
        return 0 unless exists $got->{$key};
        my $value = $got->{$key};
        return 0 if !defined $value || ref $value;
        return 0 unless $value eq $expected->{$key};
    }
    return 1;
}

sub check {
    my ($c, $test, $expected) = @_;
    my $got;
    my $ok = eval { $got = Solution::histogram($test); 1 };
    if (!$ok) {
        my $error = show("$@");
        fail("case $c: died with $error, expected " . show($expected));
        return;
    }
    if (!same_counts($got, $expected)) {
        fail("case $c: got " . show($got) . ", expected " . show($expected));
    }
    return;
}
