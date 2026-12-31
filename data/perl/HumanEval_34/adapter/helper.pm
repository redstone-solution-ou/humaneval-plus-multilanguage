use Data::Dumper ();
use Scalar::Util ();

# Marks an expected float, which is compared with a tolerance.
sub approx {
    my ($value) = @_;
    return \$value;
}

sub show {
    my ($value) = @_;
    return Data::Dumper->new([$value])->Terse(1)->Indent(0)->Useqq(1)->Dump;
}

sub same_item {
    my ($got, $want) = @_;
    return 0 if !defined $got || ref $got;
    if (ref $want) {
        return 0 if !Scalar::Util::looks_like_number($got);
        return 1 if $got == $$want;
        my $limit = 1e-6 + 1e-7 * abs($$want);
        return 0 if $limit == 9**9**9;
        return abs($got - $$want) <= $limit ? 1 : 0;
    }
    if (builtin::created_as_number($want)) {
        return 0 if !Scalar::Util::looks_like_number($got);
        return $got == $want ? 1 : 0;
    }
    return $got eq $want ? 1 : 0;
}

sub same_list {
    my ($got, $want) = @_;
    return 0 if ref $got ne 'ARRAY' || @$got != @$want;
    for my $i (0 .. $#$want) {
        return 0 if !same_item($got->[$i], $want->[$i]);
    }
    return 1;
}

sub check {
    my ($c, $list, $expected) = @_;
    my $plain = [map { ref $_ ? $$_ : $_ } @$expected];
    my $got;
    if (!eval { $got = Solution::unique($list); 1 }) {
        my $error = $@;
        chomp $error;
        fail("case $c: died with " . show($error) . ", expected " . show($plain));
        return;
    }
    if (!same_list($got, $expected)) {
        fail("case $c: got " . show($got) . ", expected " . show($plain));
    }
    return;
}
