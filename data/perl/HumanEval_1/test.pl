use strict;
use warnings;
use utf8;
use lib ".";
use Test::More;
use Solution;

sub show_value {
    my ($value) = @_;
    return 'undef' unless defined $value;
    if (ref $value eq 'ARRAY') {
        return '[' . join(', ', map { show_value($_) } @$value) . ']';
    }
    return "$value" if ref $value;
    return "\"$value\"";
}

sub same_strings {
    my ($got, $expected) = @_;
    return 0 unless ref $got eq 'ARRAY';
    return 0 unless @$got == @$expected;
    for my $i (0 .. $#$expected) {
        return 0 if !defined $got->[$i] || ref $got->[$i];
        return 0 if $got->[$i] ne $expected->[$i];
    }
    return 1;
}

sub check {
    my ($c, $paren_string, $expected) = @_;
    my $got = eval { Solution::separate_paren_groups($paren_string) };
    if (my $error = $@) {
        fail("case $c: died: $error, expected " . show_value($expected));
        return;
    }
    if (!same_strings($got, $expected)) {
        fail("case $c: got " . show_value($got) . ", expected " . show_value($expected));
    }
    return;
}

sub hep_chunk_0000 {
    check(0, "(()()) ((())) () ((())()())", ["(()())", "((()))", "()", "((())()())"]);
    print "ok 0 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(1, "() (()) ((())) (((())))", ["()", "(())", "((()))", "(((())))"]);
    print "ok 1 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(2, "(()(())((())))", ["(()(())((())))"]);
    print "ok 2 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(3, "( ) (( )) (( )( ))", ["()", "(())", "(()())"]);
    print "ok 3 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(4, "()", ["()"]);
    print "ok 4 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(5, "(())", ["(())"]);
    print "ok 5 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(6, "((()))()", ["((()))", "()"]);
    print "ok 6 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(7, "()()()", ["()", "()", "()"]);
    print "ok 7 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(8, "()(()())()", ["()", "(()())", "()"]);
    print "ok 8 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(9, "(((()()((())))))", ["(((()()((())))))"]);
    print "ok 9 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(10, "((()()))(())", ["((()()))", "(())"]);
    print "ok 10 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(11, "()(()()((())))", ["()", "(()()((())))"]);
    print "ok 11 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(12, "()()()(((()())))()(())", ["()", "()", "()", "(((()())))", "()", "(())"]);
    print "ok 12 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(13, "(((())))()((()()))", ["(((())))", "()", "((()()))"]);
    print "ok 13 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(14, "(((())))()(((())))()((()()))((()()))", ["(((())))", "()", "(((())))", "()", "((()()))", "((()()))"]);
    print "ok 14 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(15, "((((((())))()(((())))()((()()))((()())))()))(())", ["((((((())))()(((())))()((()()))((()())))()))", "(())"]);
    print "ok 15 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(16, "()(()())()(()()((())))()", ["()", "(()())", "()", "(()()((())))", "()"]);
    print "ok 16 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(17, "()(()()((()))(((()()((()))))))", ["()", "(()()((()))(((()()((()))))))"]);
    print "ok 17 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(18, "()()((((()()((()))))))", ["()", "()", "((((()()((()))))))"]);
    print "ok 18 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(19, "()()((((()()((()))))()()()))", ["()", "()", "((((()()((()))))()()()))"]);
    print "ok 19 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(20, "()()()(((()())))()((()))", ["()", "()", "()", "(((()())))", "()", "((()))"]);
    print "ok 20 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(21, "((()()((((((())))()(((())))()((()()))((()())))()))(())))(())", ["((()()((((((())))()(((())))()((()()))((()())))()))(())))", "(())"]);
    print "ok 21 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(22, "()()()(()()()(((()())))()((()))((()())))()(())", ["()", "()", "()", "(()()()(((()())))()((()))((()())))", "()", "(())"]);
    print "ok 22 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(23, "()()(()())()(()())()", ["()", "()", "(()())", "()", "(()())", "()"]);
    print "ok 23 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(24, "(((()))())()((()()))", ["(((()))())", "()", "((()()))"]);
    print "ok 24 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(25, "()()(()())()(()()((()))())()", ["()", "()", "(()())", "()", "(()()((()))())", "()"]);
    print "ok 25 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(26, "()()((((()()((()))))))()(()())()(()()((())))()", ["()", "()", "((((()()((()))))))", "()", "(()())", "()", "(()()((())))", "()"]);
    print "ok 26 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(27, "()()(((((()()((()))))))()(()())()(()))()", ["()", "()", "(((((()()((()))))))()(()())()(()))", "()"]);
    print "ok 27 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(28, "((() ((()()((((((  )))))))()()))) (()(()))()(()())", ["((()((()()(((((()))))))()())))", "(()(()))", "()", "(()())"]);
    print "ok 28 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(29, "((( ) ((( )) () (( ))))) (((( )))) (( ))", ["((()((())()(()))))", "(((())))", "(())"]);
    print "ok 29 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(30, "(()) (()) ((() ((())))()) ((())(()))()", ["(())", "(())", "((()((())))())", "((())(()))", "()"]);
    print "ok 30 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(31, "((()) ()) ()(()) (()(())())", ["((())())", "()", "(())", "(()(())())"]);
    print "ok 31 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(32, "((()) (())() (())(()))()(((())))((()()))((()))", ["((())(())()(())(()))", "()", "(((())))", "((()()))", "((()))"]);
    print "ok 32 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(33, "(((())))(((())))(((())))(((())))(((())))(((())))(((())))(((())))(((())))(((())))", ["(((())))", "(((())))", "(((())))", "(((())))", "(((())))", "(((())))", "(((())))", "(((())))", "(((())))", "(((())))"]);
    print "ok 33 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(34, "(((())))(((())))(((())))(((())))(((())))(((())))(((())))(((())))(((())))(((())))()()()()()", ["(((())))", "(((())))", "(((())))", "(((())))", "(((())))", "(((())))", "(((())))", "(((())))", "(((())))", "(((())))", "()", "()", "()", "()", "()"]);
    print "ok 34 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(35, "()()()()()()((()))()()()((()))()()()((()))()()()((()))()()()((()))()()()((()))()()()((()))()()()", ["()", "()", "()", "()", "()", "()", "((()))", "()", "()", "()", "((()))", "()", "()", "()", "((()))", "()", "()", "()", "((()))", "()", "()", "()", "((()))", "()", "()", "()", "((()))", "()", "()", "()", "((()))", "()", "()", "()"]);
    print "ok 35 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(36, "() ( ) (( )) ((( )))()(()()()) ((()())())() (()()()()()())", ["()", "()", "(())", "((()))", "()", "(()()())", "((()())())", "()", "(()()()()()())"]);
    print "ok 36 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(37, "((( ) (((()) (()) ((() ((())))()) ((())(()))()( )) () (( ))))) (((( )))) (( ))", ["((()(((())(())((()((())))())((())(()))()())()(()))))", "(((())))", "(())"]);
    print "ok 37 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(38, "(()()()()()())", ["(()()()()()())"]);
    print "ok 38 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(39, "(()) (()) ", ["(())", "(())"]);
    print "ok 39 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(40, "((( ) (((())) (()) ((() ((())((((((() ((() ((() ())))))))))))()) ((())(()))()( )) () (( ))))) (((( )))) (( ))", ["((()(((()))(())((()((())((((((()((()((()())))))))))))())((())(()))()())()(()))))", "(((())))", "(())"]);
    print "ok 40 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(41, "(()) ((((() ((()()((((((  )))))))()()))) (()(()))()(()()))) ", ["(())", "((((()((()()(((((()))))))()())))(()(()))()(()())))"]);
    print "ok 41 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(42, "((( ) (((()(())())) (()) ((() ((())((((((() ((() ((() ())))))))))))()) ((())(()))()( )) () (( ))))) (((( )))) (( ))", ["((()(((()(())()))(())((()((())((((((()((()((()())))))))))))())((())(()))()())()(()))))", "(((())))", "(())"]);
    print "ok 42 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(43, "()(())", ["()", "(())"]);
    print "ok 43 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(44, "(())()", ["(())", "()"]);
    print "ok 44 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(45, "(()(()))", ["(()(()))"]);
    print "ok 45 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(46, "((( ) (((()(())()) (()) ((() ((())((((((() ((() ((() ())))))))))))()) ((())(()))()( )) (())(()))()((((()))((())))((()()))((())))() (( ))))) (((( )))) (( ))", ["((()(((()(())())(())((()((())((((((()((()((()())))))))))))())((())(()))()())(())(()))()((((()))((())))((()()))((())))()(()))))", "(((())))", "(())"]);
    print "ok 46 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(47, "(())(())", ["(())", "(())"]);
    print "ok 47 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(48, " (()) (()) ((() ((())))()) ((())(()))()", ["(())", "(())", "((()((())))())", "((())(()))", "()"]);
    print "ok 48 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(49, "((())(()))()", ["((())(()))", "()"]);
    print "ok 49 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
}

sub hep_chunk_0001 {
    check(50, "()((()()()()()()((()))()()()((()))()()()((()))()()()((()))()()()((()))()()()((()))()()()((()))()()()))", ["()", "((()()()()()()((()))()()()((()))()()()((()))()()()((()))()()()((()))()()()((()))()()()((()))()()()))"]);
    print "ok 50 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(51, "(()(())())", ["(()(())())"]);
    print "ok 51 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(52, "", []);
    print "ok 52 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(53, "((( ) )(((())) (()(())(( ))))) (((( )))) (( ))", ["((())(((()))(()(())(()))))", "(((())))", "(())"]);
    print "ok 53 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(54, "((()) ()) ()(( )) (()(())())", ["((())())", "()", "(())", "(()(())())"]);
    print "ok 54 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(55, "(()()()())", ["(()()()())"]);
    print "ok 55 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(56, "()(()())()(())", ["()", "(()())", "()", "(())"]);
    print "ok 56 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(57, "()()()()()()((()))()()()((()))()()(())", ["()", "()", "()", "()", "()", "()", "((()))", "()", "()", "()", "((()))", "()", "()", "(())"]);
    print "ok 57 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(58, "(()(()))()(()())", ["(()(()))", "()", "(()())"]);
    print "ok 58 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(59, "((()())())()", ["((()())())", "()"]);
    print "ok 59 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(60, "((( ) (((()) (()) ((() ((()))))()) (()()()()()())((())(()))()( )) () (( ())))) (((( )))) (( ))", ["((()(((())(())((()((()))))())(()()()()()())((())(()))()())()((()))))", "(((())))", "(())"]);
    print "ok 60 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(61, "((( )) ()) ()(()) (()(())())", ["((())())", "()", "(())", "(()(())())"]);
    print "ok 61 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(62, "((((((()) ((() ((() ())))))))))", ["((((((())((()((()())))))))))"]);
    print "ok 62 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(63, "(((()) ()) ())", ["(((())())())"]);
    print "ok 63 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(64, "(())((()(((())))((()()))(((((()) (())() (())(())((())((( ) (((()) (()) ((() ((())))()) (()()()()()())((())(()))()( )) () (( ())))) (((( )))) (( )))))()))((())))))", ["(())", "((()(((())))((()()))(((((())(())()(())(())((())((()(((())(())((()((())))())(()()()()()())((())(()))()())()((()))))(((())))(()))))()))((())))))"]);
    print "ok 64 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(65, "( ) (( )) (( )( ))       ()()()", ["()", "(())", "(()())", "()", "()", "()"]);
    print "ok 65 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(66, "(())(()())()((((((()))))))", ["(())", "(()())", "()", "((((((()))))))"]);
    print "ok 66 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(67, "( )", ["()"]);
    print "ok 67 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(68, "((()))", ["((()))"]);
    print "ok 68 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(69, "((( ) ((( )) () (( )))))  (((( )))) (( ))", ["((()((())()(()))))", "(((())))", "(())"]);
    print "ok 69 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(70, "((( ) ((( )((( ) ((( )) () (( ))))) (((( )))) (( ))) () (( ))))) (((( )))) (( ))", ["((()((()((()((())()(()))))(((())))(()))()(()))))", "(((())))", "(())"]);
    print "ok 70 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(71, "() ( ) (( )) ((( )))()(()()()) ((()())())()(()()()()()())", ["()", "()", "(())", "((()))", "()", "(()()())", "((()())())", "()", "(()()()()()())"]);
    print "ok 71 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(72, "(((())))(((())))(((())))(((())))(((())))(((())))(((())))(((())()(())))(((())))(((())))()()()()()", ["(((())))", "(((())))", "(((())))", "(((())))", "(((())))", "(((())))", "(((())))", "(((())()(())))", "(((())))", "(((())))", "()", "()", "()", "()", "()"]);
    print "ok 72 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(73, "((()())())()(()()()()()())", ["((()())())", "()", "(()()()()()())"]);
    print "ok 73 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(74, "((()))(()()())", ["((()))", "(()()())"]);
    print "ok 74 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(75, "((( ))) (( ))", ["((()))", "(())"]);
    print "ok 75 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(76, "(((())))", ["(((())))"]);
    print "ok 76 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(77, "((() ((()()))))()(()()())()(()())", ["((()((()()))))", "()", "(()()())", "()", "(()())"]);
    print "ok 77 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(78, "(((((((() (((()()))))))))))", ["(((((((()(((()()))))))))))"]);
    print "ok 78 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(79, "((()))()(())", ["((()))", "()", "(())"]);
    print "ok 79 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(80, "()()()()()()((()))()()()((()))()()()((()))()()()((()))()()()", ["()", "()", "()", "()", "()", "()", "((()))", "()", "()", "()", "((()))", "()", "()", "()", "((()))", "()", "()", "()", "((()))", "()", "()", "()"]);
    print "ok 80 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(81, "(()())()", ["(()())", "()"]);
    print "ok 81 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(82, "((())(()(()(()))()(()())()()((()))()()()((()))()))()", ["((())(()(()(()))()(()())()()((()))()()()((()))()))", "()"]);
    print "ok 82 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(83, "((( ) ((( )) () (( ))))) (((( )) )) (( ))", ["((()((())()(()))))", "(((())))", "(())"]);
    print "ok 83 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(84, "((()())())()(()(((()())()(()()))()(()())()()((())))()()()((())())()()()())", ["((()())())", "()", "(()(((()())()(()()))()(()())()()((())))()()()((())())()()()())"]);
    print "ok 84 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(85, "(((()())))", ["(((()())))"]);
    print "ok 85 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
    check(86, "(())()()()((()))()()()", ["(())", "()", "()", "()", "((()))", "()", "()", "()"]);
    print "ok 86 HEP_OK_TOKEN\n" if Test::More->builder->is_passing;
}

hep_chunk_0000();
hep_chunk_0001();
pass("all cases");
done_testing();
