use strict;
use warnings;
use utf8;
use lib ".";
use Test::More;
use Solution;

sub format_value {
    my ($value) = @_;
    return 'undef' unless defined $value;
    return '[' . join(', ', map { format_value($_) } @$value) . ']'
        if ref($value) eq 'ARRAY';
    return "$value";
}

sub same_ints {
    my ($got, $expected) = @_;
    return 0 unless ref($got) eq 'ARRAY';
    return 0 unless @$got == @$expected;
    for my $i (0 .. $#$expected) {
        my $item = $got->[$i];
        return 0 unless defined $item && !ref($item);
        return 0 unless $item =~ /\A-?[0-9]+\z/;
        return 0 unless $item == $expected->[$i];
    }
    return 1;
}

sub check {
    my ($c, $paren_string, $expected) = @_;
    my $got;
    my $ok = eval { $got = Solution::parse_nested_parens($paren_string); 1 };
    if (!$ok) {
        my $error = $@;
        chomp $error;
        fail("case $c: died: $error, expected " . format_value($expected));
        return;
    }
    if (!same_ints($got, $expected)) {
        fail("case $c: got " . format_value($got) . ", expected " . format_value($expected));
    }
    return;
}

sub hep_chunk_0000 {
    check(0, "(()()) ((())) () ((())()())", [2, 3, 1, 3]);
    print "ok 0 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(1, "() (()) ((())) (((())))", [1, 2, 3, 4]);
    print "ok 1 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(2, "(()(())((())))", [4]);
    print "ok 2 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(3, "", []);
    print "ok 3 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(4, "((()))", [3]);
    print "ok 4 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(5, "(())(()())", [2]);
    print "ok 5 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(6, "(())(()(()))((()()))", [3]);
    print "ok 6 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(7, "(()()(((())))(()(())))()", [5]);
    print "ok 7 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(8, "()((()))", [3]);
    print "ok 8 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(9, "(())", [2]);
    print "ok 9 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(10, "()()()", [1]);
    print "ok 10 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(11, "()(())", [2]);
    print "ok 11 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(12, "(((())(()(()))((()()))))(()(()))((()()))", [5]);
    print "ok 12 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(13, "(()()(()(())((()()(((())))(()(())))())(((()))))(()(())))()", [8]);
    print "ok 13 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(14, "((()(())(()(()))((()()))))", [5]);
    print "ok 14 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(15, "(()()(((())))(()(())(((())(()(()))((()()))))(()(()))((()()))))()", [7]);
    print "ok 15 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(16, "((()()(((())))(()(())))())((()()))", [6]);
    print "ok 16 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(17, "(()()(((())((()()(((())))(()(())))())(((()))))(()(()))))()", [9]);
    print "ok 17 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(18, "()(()()(((())))(()(())(((())(()(()))((()()))))(()(()))((()()))))()((()))", [7]);
    print "ok 18 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(19, "((()(())((()(()))((()())))))", [6]);
    print "ok 19 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(20, "((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))", [11]);
    print "ok 20 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(21, "((((((())(())))())((()()()(()(((()(()))))))))()(((())(()(()))((()()()))()))((()))()(()))()", [10]);
    print "ok 21 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(22, "()()()()()()", [1]);
    print "ok 22 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(23, "((((((()))(()()((()))))(()))))", [8]);
    print "ok 23 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(24, "(((())))", [4]);
    print "ok 24 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(25, "((()())()())", [3]);
    print "ok 25 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(26, "()()()()()", [1]);
    print "ok 26 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(27, "((((())()))()(()))(())", [5]);
    print "ok 27 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(28, "((())()()()((((())(())))))", [6]);
    print "ok 28 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(29, "(((((((()()()((()))(())()((()))((()())(())))))))()())()())", [10]);
    print "ok 29 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(30, "((((())())))(())(())", [5]);
    print "ok 30 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(31, "()(((())))", [4]);
    print "ok 31 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(32, "(((((((())))))))", [8]);
    print "ok 32 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(33, "(((((()(((()))))(()))()()())(())))()(())(())", [9]);
    print "ok 33 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(34, "((())())()()", [3]);
    print "ok 34 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(35, "((())()()((((())(())))))", [6]);
    print "ok 35 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(36, "(()(())()())", [3]);
    print "ok 36 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(37, "((((())(())))()()())((()))(())", [5]);
    print "ok 37 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(38, "((()))()()()", [3]);
    print "ok 38 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(39, "((((())())))(())", [5]);
    print "ok 39 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(40, "(((((((((((((((())))))))))))))))", [16]);
    print "ok 40 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(41, "((((((((((((())()()()))()))))(()))(())))))", [13]);
    print "ok 41 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(42, "(((((((())((((())(())))))))())))()", [11]);
    print "ok 42 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(43, "((((())((())))()(())))", [6]);
    print "ok 43 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(44, "((((((((((()))))))((()))()))))", [11]);
    print "ok 44 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(45, "(()(())())", [3]);
    print "ok 45 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(46, "()", [1]);
    print "ok 46 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(47, "((((((((((())))))))((()))((((((((())((((())(())))(((()()((())((()))(()((((()))()())))))())((((())))((()((((((())))))))))())))))()((((())))))))))))", [22]);
    print "ok 47 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(48, "((((((((()(()))))))(((()))()))))", [10]);
    print "ok 48 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(49, "((((((((((((((()))))))((()))()))))))))", [15]);
    print "ok 49 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
}

sub hep_chunk_0001 {
    check(50, "((((((((((((((()))))))((()))())((((((((()(()))))))(((()))())))))))))))", [17]);
    print "ok 50 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(51, "((((())())(((((((())((((())(()))))(((()()((())((()))(()((((()))()())))))())((((())))((()((((((())))))))))())))))()((((()))))))))(())(())", [19]);
    print "ok 51 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(52, "((((())((()))())(())))", [6]);
    print "ok 52 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(53, "((())()())", [3]);
    print "ok 53 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(54, "()()()()()((((((((((()))))))((()))()))))()", [11]);
    print "ok 54 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(55, "((((((((((())))))((()))))(()))))", [11]);
    print "ok 55 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(56, "((((((((((())))))))((()))((((((((())((((())(())))(((()()((())((()))(()((((()))()())))))())((((()))))((()(((((((())))))))))())))))()((((())))))))))))", [22]);
    print "ok 56 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(57, "((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()((((()))))))))))((((((()()()((()))(())()(((((())))))))))))", [12]);
    print "ok 57 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(58, "(((((()()()((()))(())()((()))())))))(()((((((((((()))))))((())))))))", [12]);
    print "ok 58 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(59, "((((((()))(()()((())))))))", [8]);
    print "ok 59 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(60, "(((((((()))))(()))))", [8]);
    print "ok 60 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(61, "()()()()", [1]);
    print "ok 61 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(62, "(((((()()()((()))(())()((()))((()())((((((()))(()()((()))))(()))))(())))))))", [14]);
    print "ok 62 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(63, "((((((()))(()()((())(((((()()()((()))(())()((()))((()())(())))))))))))))", [14]);
    print "ok 63 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(64, "(((())((((((()(()))))))((((((((((((()))))))((())(()))())))((()))))))((()))))", [16]);
    print "ok 64 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(65, "((((((((()(())))()))(((())))()))))", [10]);
    print "ok 65 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(66, "((((((((((()))))))((()))())))((())()()))", [11]);
    print "ok 66 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(67, "(((((((())((((())(())))(((()()((())((()))(()(((((()))()())))))))((((())))((()((((((())))))))))())))))())((((()))))))", [18]);
    print "ok 67 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(68, "(((((((((())((((())(())))(((()()((())((()))(()((((()))()())))))())((((())))((()((((((())))))))))())))))()((((()))))))((((())())))(())(())((((((((()))))))((())))())))((())()()))", [20]);
    print "ok 68 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
}

hep_chunk_0000();
hep_chunk_0001();
pass("all cases");
done_testing();
